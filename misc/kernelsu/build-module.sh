#!/usr/bin/env bash
# Build the KernelSU module against the supplied WSL kernel tree.
set -euo pipefail
export LC_ALL=C
here=$(dirname "$(realpath "$0")")
bundle=$(realpath -e "$here/../../prebuilts/kernelsu")
release="$bundle/release"
[[ -f $release/SHA256SUMS ]] || { echo 'Missing prebuilts/kernelsu/release/SHA256SUMS.' >&2; exit 1; }
expected_release=7.2.8-microsoft-standard-WSL2
expected_id=4a651bdb165639475fb3f55930a2fe856feec47e
mode=${1:-reference}
if (( $# > 1 )); then echo 'usage: build-module.sh [reference|strict]' >&2; exit 2; fi
case "$mode" in
  reference) modpost_args=(KBUILD_MODPOST_WARN=1) ;;
  strict) modpost_args=() ;;
  *) echo 'usage: build-module.sh [reference|strict]' >&2; exit 2 ;;
esac
kernel_dir=$(realpath -e "${KDIR:-/lib/modules/$expected_release/build}") || {
  echo 'Set KDIR to the fully built matching WSL kernel tree.' >&2; exit 1; }
[[ $(cat "$kernel_dir/include/config/kernel.release") == "$expected_release" &&
   -s "$kernel_dir/Module.symvers" ]] || { echo 'Wrong or incomplete kernel build tree' >&2; exit 1; }
readelf -n "$kernel_dir/vmlinux" | grep -F "Build ID: $expected_id" >/dev/null || {
  echo 'Unsupported kernel build ID' >&2; exit 1; }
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
ko="$work/obj/kernelsu.ko"
[[ $(modinfo -F name "$ko") == kernelsu && $(modinfo -F vermagic "$ko") == "$expected_release "* ]] || { echo 'Wrong module metadata' >&2; exit 1; }
stage=$(mktemp -d "$release/.module.XXXXXXXX")
install -m644 "$ko" "$stage/kernelsu.ko"
# Verify the companion assets, then publish the module followed by its checksum manifest.
python3 -B - "$bundle" "$stage" <<'PY'
import os, sys
from pathlib import Path
base,stage=map(Path,sys.argv[1:]);sys.path.insert(0,str(base))
from deploy import PINNED, digest, require
release=base/'release'
for name,sha in PINNED.items():
    require(digest((release/name).read_bytes())==sha,'Unchanged asset failed validation: '+name)
checks={**PINNED,'kernelsu.ko':digest((stage/'kernelsu.ko').read_bytes())}
(stage/'SHA256SUMS').write_text(''.join(f'{checks[k]}  {k}\n' for k in sorted(checks)),encoding='ascii')
os.replace(stage/'kernelsu.ko',release/'kernelsu.ko')
os.replace(stage/'SHA256SUMS',release/'SHA256SUMS')
print('Published:',release/'kernelsu.ko',checks['kernelsu.ko'])
PY
