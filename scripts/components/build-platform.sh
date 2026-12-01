#!/usr/bin/env bash
# Build the platform components in the supplied Android source checkout.
set -euo pipefail
[[ $# == 2 ]] || { echo 'Usage: bash scripts/components/build-platform.sh {check|prepare|build} ANDROID_BUILD_TOP' >&2; exit 2; }
mode=$1; top=$(realpath -e "$2"); root=$(cd -P "$(dirname "$0")/../.." && pwd)
case $mode in check|prepare|build) ;; *) exit 2;; esac
paths=(frameworks/native external/skia)
pins=(8d37c25e5592cdf2ceb78c1156de33182e39036c 22f5edb6c1bf350d1d9d67bb429db1a5539f3c05)
patches=("$root/src/android/surfaceflinger/frameworks-native.patch" "$root/src/android/ui/skia-full-clear.patch")
pending=()
for i in 0 1; do
    dir="$top/${paths[i]}"; p=${patches[i]}
    [[ $(git -C "$dir" rev-parse HEAD) == "${pins[i]}" ]] || { echo "Unexpected revision: $dir" >&2; exit 1; }
    if git -C "$dir" apply --reverse --check "$p" 2>/dev/null; then echo "Already applied: ${paths[i]}"
    elif git -C "$dir" apply --check "$p"; then pending+=("$i"); echo "Ready: ${paths[i]}"
    else exit 1; fi
done
[[ $mode != check ]] || exit 0
if [[ $mode == prepare ]]; then
    for i in "${pending[@]}"; do git -C "$top/${paths[i]}" apply "${patches[i]}"; done
    exit 0
fi
((${#pending[@]} == 0)) || { echo 'Run prepare first.' >&2; exit 1; }
: "${TARGET_PRODUCT:?Source build/envsetup.sh and select the matching x86_64 Waydroid lunch target first}"
: "${ANDROID_PRODUCT_OUT:?Missing lunch product output}"
cd "$top"; build/soong/soong_ui.bash --make-mode -j"${JOBS:-2}" surfaceflinger libhwui
out="$root/out/platform"; mkdir -p "$out"
install -m755 "$ANDROID_PRODUCT_OUT/system/bin/surfaceflinger" "$out/"
install -m644 "$ANDROID_PRODUCT_OUT/system/lib64/libhwui.so" "$out/"
(cd "$out"; sha256sum surfaceflinger libhwui.so > SHA256SUMS)
