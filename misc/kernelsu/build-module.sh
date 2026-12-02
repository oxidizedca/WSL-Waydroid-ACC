#!/usr/bin/env bash
# Build the KernelSU module against the supplied WSL kernel tree.
set -euo pipefail
export LC_ALL=C
here=$(dirname "$(realpath "$0")")
bundle=$(realpath -e "$here/../../prebuilts/kernelsu")
release="$bundle/release"
[[ -f $release/SHA256SUMS ]] || { echo 'Missing prebuilts/kernelsu/release/SHA256SUMS.' >&2; exit 1; }
mode=${1:-strict}
usage() { echo 'Usage: build-module.sh [strict|permissive]'; }
if (( $# > 1 )); then usage >&2; exit 2; fi
case "$mode" in
  permissive) modpost_args=(KBUILD_MODPOST_WARN=1) ;;
  strict) modpost_args=() ;;
  -h|--help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac
die() { echo "Error: $*" >&2; exit 1; }
kernel_dir=$(realpath -e "${KDIR:-/lib/modules/$(uname -r)/build}") || die 'Set KDIR to the target kernel build directory.'
for file in Makefile include/config/kernel.release include/config/auto.conf Module.symvers vmlinux; do
  [[ -s "$kernel_dir/$file" ]] || die "Incomplete KDIR: missing $file"
done
expected_release=$(<"$kernel_dir/include/config/kernel.release")
[[ $expected_release =~ ^[0-9][A-Za-z0-9._+-]{0,63}$ ]] || die 'Invalid kernel.release'
config="$kernel_dir/include/config/auto.conf"
for key in X86_64 MODULES KPROBES KALLSYMS; do
  grep -qx "CONFIG_$key=y" "$config" || die "Target needs CONFIG_$key=y"
done
grep -Eq '^CONFIG_EXT4_FS=[ym]$' "$config" || die 'Target needs CONFIG_EXT4_FS=y or m'
build_id=$(readelf -n "$kernel_dir/vmlinux" | awk '/Build ID:/ {print $3}')
[[ $build_id =~ ^([0-9a-f]{2})+$ ]] || die 'Expected one GNU build ID in target vmlinux'
printf 'Kernel target: %s (%s), modpost: %s\n' "$expected_release" "$build_id" "$mode"
work=$(mktemp -d "${TMPDIR:-/tmp}/ksu-module.XXXXXXXX")
stage=''
cleanup() {
  rm -rf -- "$work"
  if [[ -n "$stage" ]]; then rm -rf -- "$stage"; fi
}
trap cleanup EXIT
# Native Linux storage preserves the source archive's file modes and UAPI symlinks.
src="$here/kernel-su"
(cd "$src" && sha256sum --check SHA256SUMS) || {
  echo 'Invalid source archive; if this is a Git LFS checkout, run git lfs pull.' >&2; exit 1; }
tar -xzf "$src/KernelSU.tar.gz" -C "$work"
for patch in "$src"/patches/*.patch; do
  GIT_CEILING_DIRECTORIES="$work" git -C "$work/KernelSU" apply "$patch"
done
[[ -d "$work/KernelSU/kernel/include/uapi" ]] || { echo 'KernelSU UAPI symlink missing from source archive.' >&2; exit 1; }
unset KBUILD_MODPOST_WARN KBUILD_MODPOST_NOFINAL
make -C "$kernel_dir" -j"${JOBS:-6}" M="$work/KernelSU/kernel" MO="$work/obj" "${modpost_args[@]}" \
    CONFIG_KSU=m CONFIG_KSU_NON_ANDROID=y CONFIG_KSU_SELINUX=n \
    CONFIG_KSU_X86_PATCH_SYSCALL_DISPATCHER=y CONFIG_KSU_DEBUG=n \
    KSU_GIT_VERSION=2713 KSU_EXPECTED_SIZE=0x02ec \
    KSU_EXPECTED_HASH=d77ee93d9af4c1dbf8b89cf50fd9953db3a61b9142e009a9effeeedb5693eb4f modules
# Kernels before separate external-module output support write next to M's sources.
ko="$work/obj/kernelsu.ko"
[[ -f $ko ]] || ko="$work/KernelSU/kernel/kernelsu.ko"
[[ -s $ko ]] || die 'Kbuild did not produce kernelsu.ko'
[[ $(modinfo -F name "$ko") == kernelsu && $(modinfo -F vermagic "$ko") == "$expected_release "* ]] || { echo 'Wrong module metadata' >&2; exit 1; }
stage=$(mktemp -d "$release/.module.XXXXXXXX")
install -m644 "$ko" "$stage/kernelsu.ko"
# Verify the companion assets, then publish the module followed by its checksum manifest.
python3 -B - "$bundle" "$stage" "$expected_release" "$build_id" "$mode" <<'PY'
import json, os, sys
from pathlib import Path
base,stage=map(Path,sys.argv[1:3]);sys.path.insert(0,str(base))
from deploy import PINNED, digest, require, validate_target
release=base/'release'
for name,sha in PINNED.items():
    require(digest((release/name).read_bytes())==sha,'Unchanged asset failed validation: '+name)
ko=(stage/'kernelsu.ko').read_bytes()
target=dict(arch='x86_64',release=sys.argv[3],build_id=sys.argv[4],module_sha256=digest(ko),modpost_mode=sys.argv[5])
validate_target(target,ko)
metadata=(json.dumps(target,indent=2)+'\n').encode('ascii')
(stage/'kernel-target.json').write_bytes(metadata)
checks={**PINNED,'kernelsu.ko':digest(ko),'kernel-target.json':digest(metadata)}
(stage/'SHA256SUMS').write_text(''.join(f'{checks[k]}  {k}\n' for k in sorted(checks)),encoding='ascii')
os.replace(stage/'kernelsu.ko',release/'kernelsu.ko')
os.replace(stage/'kernel-target.json',release/'kernel-target.json')
os.replace(stage/'SHA256SUMS',release/'SHA256SUMS')
print('Published:',release/'kernelsu.ko',checks['kernelsu.ko'])
PY
