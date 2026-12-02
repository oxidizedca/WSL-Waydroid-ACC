#!/usr/bin/env bash
# Native x86_64 Dozen ICD, loaded by the Android HAL through the glibc bridge.
set -euo pipefail
root=$(cd -P "$(dirname "$0")/../.." && pwd); patches="$root/src/mesa/dzn/patches"
out=$(realpath -m "${1:-$root/out/build/android/vendor/lib64/waydroid-acc/vulkan}")
work=$(realpath -m "${ACC_WORK:-${XDG_CACHE_HOME:-$HOME/.cache}/wsl-waydroid-acc/$(printf %s "$root"|sha256sum|cut -c1-12)}")
mkdir -p "$out" "$work"; exec 7>"$work/icd.lock"; flock 7
archive="$root/vendor/mesa-26.3.0.tar.xz"
(cd "$root/vendor"; grep '  mesa-26.3.0.tar.xz$' SHA256SUMS | sha256sum --strict --quiet -c -)
key=$( (sha256sum < "$archive"; while IFS= read -r p; do sha256sum < "$patches/$p"; done < "$patches/series") | sha256sum | cut -c1-16)
src="$work/dzn-$key"; b="$src-build"
if [[ ! -d $src ]]; then
    tmp=$(mktemp -d "$work/.dzn.XXXXXXXX"); trap 'rm -rf -- "$tmp"' EXIT
    tar -xf "$archive" --strip-components=1 -C "$tmp"
    (cd "$tmp"; while IFS= read -r p; do git apply --check "$patches/$p"; git apply "$patches/$p"; done < "$patches/series")
    mv -T "$tmp" "$src"; trap - EXIT
fi
if [[ ! -f $b/build.ninja ]]; then
    meson setup "$b" "$src" -Dplatforms= -Dgallium-drivers= -Dvulkan-drivers=microsoft-experimental -Degl=disabled -Dglx=disabled -Dgbm=disabled -Dllvm=disabled -Dopengl=false -Dgles1=disabled -Dgles2=disabled -Dvideo-codecs= -Dgallium-rusticl=false -Dbuildtype=release
fi
ninja -C "$b" -j "${JOBS:-4}" src/microsoft/vulkan/libvulkan_dzn.so
install -m644 "$b/src/microsoft/vulkan/libvulkan_dzn.so" "$out/"
