#!/usr/bin/env bash
# Build the three Android x86_64 Vulkan backends and their public dispatcher.
set -euo pipefail
[[ $# -ge 1 && $# -le 2 ]] || { echo "Usage: $0 MESA_26_0_8_SOURCE [output-directory]" >&2; exit 2; }
r=$(cd -P "$(dirname "$0")/../.." && pwd)
mesa=$(realpath "$1"); d="$r/src/mesa/dzn"
out=$(realpath -m "${2:-$r/out/build/android/vendor/lib64/hw}")
icd=/vendor/lib64/waydroid-acc/vulkan/libvulkan_dzn.so
ndk=$(realpath -e -- "${ANDROID_NDK_HOME:?Set ANDROID_NDK_HOME to NDK r27c}")
if [[ -n ${GLSLANG:-} ]]; then shader=$(command -v -- "$GLSLANG") || { echo "GLSLANG executable not found: $GLSLANG" >&2; exit 2; }
else shader=$(command -v glslang || command -v glslangValidator || { echo 'Install glslang or set GLSLANG to its executable.' >&2; exit 1; }); fi
GLSLANG=$(realpath -e -- "$shader"); export GLSLANG
cc=("$ndk/toolchains/llvm/prebuilt/linux-x86_64/bin/clang-18" --target=x86_64-linux-android29)

mkdir -p "$out"
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
cd "$work"
python3 "$d/astc/generate.py" "$mesa"
for unit in convert scan; do
    "${cc[@]}" -O2 -fPIC -fno-builtin -frounding-math -mlong-double-80 -fvisibility=hidden -c "$r/src/acc/guest-x87/$unit.c" -o "$unit.o"
done
for unit in makecontext.c state.c switch.S; do
    "${cc[@]}" -O1 -fPIC -fno-builtin -fvisibility=hidden -I "$r/src/acc/guest-context" -c "$r/src/acc/guest-context/$unit" -o "${unit%.*}.o"
done
flags=(-O1 -g -fPIC -I "$r/src/include/android_stub")
# The system HAL loads its guest libraries from the read-only vendor image.
if [[ $icd == /vendor/lib64/waydroid-acc/vulkan/libvulkan_dzn.so ]]; then
    flags+=(-DACC_DZN_SYSTEM '-DACC_GUEST_RUNTIME="/vendor/lib64/waydroid-acc/vulkan"')
fi
"${cc[@]}" "${flags[@]}" -I "$r/src/acc" "-DACC_DZN_PATH=\"$icd\"" -fno-builtin -fno-emulated-tls -c "$d/hal/hal.c" -o hal.o
for role in app sf ui; do
    "${cc[@]}" "${flags[@]}" -I "$r/src/acc" -I "$d/hal" -I "$d/include" -c "$d/roles/$role/wsi.c" -o "$role.o"
done
"${cc[@]}" "${flags[@]}" -I "$work" -c "$d/hal/narrow.c" -o narrow.o
for role in app sf ui; do
    "${cc[@]}" -shared -Wl,-z,defs,-soname,vulkan.pastel.so hal.o "$role.o" narrow.o convert.o scan.o makecontext.o state.o switch.o -lm -llog -ldl -lnativewindow -o "$out/acc-dzn-$role.so"
done
"${cc[@]}" -shared -fPIC -O2 -I "$r/src/include/android_stub" "$d/hal/system-router.c" -ldl -o "$out/vulkan.pastel.so"
