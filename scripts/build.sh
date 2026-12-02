#!/usr/bin/env bash
# Build and verify the portable ACC payload before offering deployment.
set -euo pipefail
root=$(cd -P "$(dirname "$0")/.." && pwd)
prompt=1
list_packages=0
for arg in "$@"; do case $arg in
    --no-deploy) prompt=0;;
    --list-packages) list_packages=1;;
    --offscreen) :;; # Offscreen validation runs when the target environment is available.
    -h|--help) echo "Usage: bash scripts/build.sh [--no-deploy | --list-packages]"; exit;;
    *) echo "Unknown option: $arg" >&2; exit 2;;
esac; done
packages=(build-essential binutils git curl ca-certificates unzip dpkg xz-utils meson ninja-build pkgconf bison flex
    python3 python3-mako python3-packaging python3-yaml directx-headers-dev
    libdrm-dev libelf-dev libexpat1-dev zlib1g-dev libzstd-dev libdisplay-info-dev
    libwayland-bin libwayland-dev wayland-protocols libudev-dev libinput-dev libevdev-dev
    libxkbcommon-dev libxcb1-dev libpixman-1-dev libgbm-dev libegl-dev libgl-dev libgles-dev libpng-dev
    libcairo2-dev libpango1.0-dev libfontconfig-dev libglib2.0-dev liblcms2-dev libssl-dev libsystemd0)
if ((list_packages)); then printf '%s\n' "${packages[@]}"; exit 0; fi
echo '[1/6] Checking Ubuntu build dependencies'
[[ $(uname -m) == x86_64 ]] || { echo 'An x86_64 Linux build host is required.' >&2; exit 1; }
missing=()
for p in "${packages[@]}"; do [[ $(dpkg-query -W -f='${db:Status-Status}' "$p" 2>/dev/null) == installed ]] || missing+=("$p"); done
(( ${#missing[@]} == 0 )) || { echo "Missing packages: sudo apt install ${missing[*]}" >&2; exit 1; }
python3 -c 'import hashlib; assert hasattr(hashlib, "file_digest"), "Python 3.11+ required"'
echo '[2/6] Preparing pinned toolchains'
bash "$root/scripts/toolchains/prepare-toolchains.sh"
sdk="$root/toolchains/installed/android-ndk-r27c"
ndk="$sdk/toolchains/llvm/prebuilt/linux-x86_64/bin"
export GLSLANG="$root/toolchains/installed/glslang-tools/usr/bin/glslang"
export PATH="${GLSLANG%/*}:$PATH"
inputs="$root/prebuilts/acc/waydroid-x86_64-qpr2"
(cd "$inputs"; sha256sum --strict --quiet -c SHA256SUMS) || { echo 'Fetch the pinned integration inputs with git lfs pull.' >&2; exit 1; }
echo "[3/6] Output: $root/out/build"
tag=$(printf '%s' "$root" | sha256sum | cut -c1-12)
work=$(realpath -m "${ACC_WORK:-${XDG_CACHE_HOME:-$HOME/.cache}/wsl-waydroid-acc/$tag}")
mkdir -p "$work" "$root/out"
exec 8>"$root/out/.acc-build.lock"; flock 8
stage=$(mktemp -d "$root/out/.acc-build.XXXXXXXX")
trap 'rm -rf -- "$stage"' EXIT
bundle="$stage/payload"; out="$bundle/runtime"; mkdir -p "$out"
echo '[4/6] Compiling ACC'
(cd "$root/vendor" && sha256sum --strict --quiet -c SHA256SUMS)
# Include the vendor revision in the build directory to isolate Meson caches.
prepare(){
    local project=$1 archive=$2 checksum dst manifest old file
    checksum=$(sha256sum "$root/vendor/$archive" | cut -c1-12)
    dst="$work/$project-$checksum"
    if [[ ! -e $dst/meson.build ]]; then
        local tmp
        tmp=$(mktemp -d "$work/.unpack.XXXXXXXX")
        tar -xzf "$root/vendor/$archive" -C "$tmp"
        mv -T "$tmp" "$dst"
    fi
    manifest="$dst/.acc-overlay"
    local list
    list=$(mktemp "$work/.overlay.XXXXXXXX")
    # The Vulkan ICD and Gallium use separate Mesa source trees.
    (cd "$root/src/$project" && {
        if [[ $project == mesa ]]; then
            find . -path ./dzn -prune -o -type f ! -name cmd_line.txt ! -name texture.xml -print
        else
            find . -type f ! -name cmd_line.txt ! -name texture.xml -print
        fi
    } | LC_ALL=C sort) >"$list"
    if [[ -f $manifest ]]; then
        while IFS= read -r old; do
            if tar -tzf "$root/vendor/$archive" "$old" >/dev/null 2>&1; then
                tar -xzf "$root/vendor/$archive" -C "$dst" "$old"; touch "$dst/$old"
            else
                rm -f -- "$dst/$old"
            fi
        done < <(LC_ALL=C comm -23 "$manifest" "$list")
    fi
    while IFS= read -r file; do
        cmp -s "$root/src/$project/$file" "$dst/$file" || install -D -m644 "$root/src/$project/$file" "$dst/$file"
    done <"$list"
    mv -f "$list" "$manifest"
    printf '%s\n' "$dst"
}
jobs=${JOBS:-4}
mesa=$(prepare mesa mesa-26.0.8.tar.gz)
python3 "$root/scripts/codegen/emit-astc-nir.py" "$root/vendor/mesa-26.0.8-astc-rgba8.nirpack" "$mesa/src/mesa/state_tracker/st_acc_astc_data.h"
mb="$mesa-build"
if [[ ! -f $mb/build.ninja ]]; then
    meson setup "$mb" "$mesa" -Dplatforms= -Degl-native-platform=surfaceless -Dgallium-drivers=d3d12 \
        -Dvulkan-drivers= -Dglx=disabled -Dgbm=disabled -Dllvm=disabled -Dbuildtype=release \
        -Dgallium-va=disabled -Dvideo-codecs= -Dgallium-rusticl=false
fi
gallium=libgallium-26.0.8.so
ninja -C "$mb" -j "$jobs" "src/gallium/targets/dri/$gallium" src/egl/libEGL.so.1.0.0
egl="$mb/src/egl"
install -m755 "$mb/src/gallium/targets/dri/$gallium" "$out/"

weston=$(prepare weston weston-14.0.2.tar.gz)
gl="$weston/libweston/renderer-gl"
wb="$weston-build"
# Compile the same RGBA8 geometry contract into Weston and the Android/host peers.
cmp -s "$root/src/acc/shared-layout.h" "$gl/shared-layout.h" ||
    install -m644 "$root/src/acc/shared-layout.h" "$gl/shared-layout.h"
generate_protocol(){
    local mode=$1 file=$2
    wayland-scanner "$mode" "$root/src/weston/texture.xml" "$gl/$file.new"
    if cmp -s "$gl/$file.new" "$gl/$file"; then rm "$gl/$file.new"; else mv "$gl/$file.new" "$gl/$file"; fi
}
generate_protocol server-header wd-server.h
generate_protocol private-code wd-protocol.c
if [[ ! -f $wb/build.ninja ]]; then
    meson setup "$wb" "$weston" --prefix=/usr --libdir=lib/x86_64-linux-gnu \
        -Dbackend-drm=false -Dbackend-drm-screencast-vaapi=false -Dbackend-default=wayland \
        -Dbackend-headless=false -Dbackend-pipewire=false -Dbackend-rdp=false -Dbackend-vnc=false \
        -Dbackend-x11=false -Dremoting=false -Dpipewire=false -Dscreenshare=false -Dxwayland=false \
        -Dshell-desktop=false -Dshell-fullscreen=false -Dshell-ivi=false -Dshell-kiosk=false \
        -Dcolor-management-lcms=false -Dimage-jpeg=false -Dimage-webp=false -Dsystemd=false \
        '-Dtools=[]' '-Dsimple-clients=[]' -Ddemo-clients=false -Dtests=false -Ddoc=false
fi
ninja -C "$wb" -j "$jobs" libweston/renderer-gl/gl-renderer.so libweston/libweston-14.so.0.0.2 libweston/backend-wayland/wayland-backend.so
install -m755 "$wb/libweston/backend-wayland/wayland-backend.so" "$out/"
install -m755 "$wb/libweston/renderer-gl/gl-renderer.so" "$out/"
install -m755 "$wb/libweston/libweston-14.so.0.0.2" "$out/libweston-14.so.0"

src="$root/src/acc"
cc=("$ndk/clang-18" -O1 -g "-ffile-prefix-map=$root=." -fno-builtin -fPIC)
api21=(--target=x86_64-linux-android21)
api29=(--target=x86_64-linux-android29)
obj="$work/android"
mkdir -p "$obj"
"${cc[@]}" "${api29[@]}" -O2 -frounding-math -mlong-double-80 -fvisibility=hidden -c "$src/guest-x87/convert.c" -o "$obj/x87.o"
"${cc[@]}" "${api29[@]}" -O2 -frounding-math -mlong-double-80 -fvisibility=hidden -c "$src/guest-x87/scan.c" -o "$obj/x87-scan.o"
"${cc[@]}" "${api29[@]}" -fvisibility=hidden -I "$src/guest-context" -c "$src/guest-context/makecontext.c" -o "$obj/ctx-makecontext.o"
"${cc[@]}" "${api29[@]}" -fvisibility=hidden -I "$src/guest-context" -c "$src/guest-context/state.c" -o "$obj/ctx-state.o"
"${cc[@]}" "${api29[@]}" -fvisibility=hidden -I "$src/guest-context" -c "$src/guest-context/switch.S" -o "$obj/ctx-switch.o"
"${cc[@]}" "${api29[@]}" -fno-emulated-tls -c "$src/loader_so.c" -o "$obj/loader.o"
"${cc[@]}" "${api21[@]}" -I "$root/src/include/android_stub" -c "$src/native-window.c" -o "$obj/window.o"
for unit in egl_shim egl_image egl_present_angle; do
    "${cc[@]}" "${api21[@]}" -I "$root/src/include" -c "$src/$unit.c" -o "$obj/$unit.o"
done
"${cc[@]}" "${api29[@]}" -shared -Wl,-z,defs,-soname,libEGL_d3d12.so \
    "$obj"/{loader,x87,x87-scan,ctx-makecontext,ctx-state,ctx-switch,window,egl_shim,egl_image,egl_present_angle}.o -lm -llog -o "$out/libEGL_angle.so"
"${cc[@]}" "${api21[@]}" -c "$src/gles_shim.c" -o "$obj/gles.o"
"${cc[@]}" "${api21[@]}" -c "$src/gles_stubs.S" -o "$obj/stubs.o"
"${cc[@]}" "${api21[@]}" --driver-mode=g++ -std=c++17 -fno-exceptions -fno-rtti -c "$src/platform.cpp" -o "$obj/platform.o"
python3 "$root/scripts/codegen/generate-gles1.py" "$ndk" "$obj"
"${cc[@]}" "${api21[@]}" -shared -Wl,-z,defs,-soname,libGLESv2_d3d12.so @"$obj/aliases.rsp" \
    "$obj/gles.o" "$obj/stubs.o" "$obj/platform.o" "$obj/fixed.c" -o "$out/libGLESv2_angle.so"
# The HAL's platform filename and its Android ABI name are independent.
hwc_soname=$(<"$src/hardware/hwcomposer.soname")
"${cc[@]}" "${api21[@]}" -shared -O2 -I "$src" -I "$root/src/include" -Wl,-z,defs,-soname,"$hwc_soname" \
    "$src/adapter.c" "$src/wd-client.c" "$src/core.c" -ldl -llog -o "$out/hwcomposer.phase-parent.so"
"${cc[@]}" "${api29[@]}" -shared -O2 -I "$src" -I "$root/src/include" "$root/src/android/hwc/phase.c" -ldl -llog -o "$out/hwcomposer.waydroid.so"

host=(cc -I"$src" -std=gnu11 -O2 -Wall "-L$egl" "-Wl,-rpath-link,$mb/src/gallium/targets/dri" -Wl,-rpath,'$ORIGIN/../host/egl')
"${host[@]}" "$root/src/host/consumer.c" -l:libEGL.so.1 -lcrypto -o "$out/texture-consumer"
# Build BLAKE3 from its pinned C sources with runtime dispatch for x86-64.
b3key=$(sha256sum "$root/vendor/blake3-1.8.2.crate" | cut -c1-12)
b3="$work/blake3-$b3key"
if [[ ! -f $b3/c/blake3.h ]]; then
    tmp=$(mktemp -d "$work/.blake3.XXXXXXXX")
    tar -xzf "$root/vendor/blake3-1.8.2.crate" --strip-components=1 -C "$tmp" blake3-1.8.2/c
    mv -T "$tmp" "$b3"
fi
b3src=("$b3"/c/{blake3,blake3_portable,blake3_dispatch}.c
       "$b3"/c/blake3_{sse2,sse41,avx2,avx512}_x86-64_unix.S)
"${host[@]}" -I"$b3/c" "$root/src/host/broker.c" "${b3src[@]}" -l:libEGL.so.1 -l:libsystemd.so.0 -o "$out/input-broker"
cc -O2 -Wall -Wextra -Werror "$root/src/host/virtual-touch.c" -o "$out/virtual-touch"
# The Android ADB PNG encoder links the compressor and checksum routines.
png_vendor=$(mktemp -d "$work/.png.XXXXXXXX")
(
    trap 'rm -rf -- "$png_vendor"' EXIT
    tar -xzf "$root/vendor/libdeflate-1.23.tar.gz" -C "$png_vendor"
    l="$png_vendor/libdeflate-1.23"
    "$ndk/clang-18" "${api29[@]}" -std=c11 -O3 -Wall -Wextra -Werror -I"$l" \
        -c "$root/src/tools/adb-png.c" -o "$png_vendor/adb-png.o"
    "$ndk/clang-18" "${api29[@]}" -std=c11 -O3 -I"$l" "$png_vendor/adb-png.o" "$l"/lib/{deflate_compress,zlib_compress,adler32,crc32,utils,x86/cpu_features}.c \
        -o "$out/waydroid-acc-png"
)
ANDROID_NDK_HOME=$(realpath "$ndk/../../../../..") bash "$root/scripts/components/build-dzn-hal.sh" "$mesa" "$out/android/vendor/lib64/hw"
ACC_WORK="$work" JOBS="$jobs" bash "$root/scripts/components/build-dzn-icd.sh" "$out/android/vendor/lib64/waydroid-acc/vulkan"
# Add the pinned image and host binaries, then verify them against their input manifest.
tar --no-same-owner -xzf "$inputs/image-inputs.tar.gz" -C "$bundle"
(cd "$bundle"; sha256sum --strict --quiet -c "$inputs/files.sha256")
cp -a "$root/src/services" "$out/services"
install -Dm755 "$root/src/android/ui/acc-systemui-hwui" "$out/android/system/bin/acc-systemui-hwui"
install -m755 "$root/scripts/"{deploy.sh,migrate-layout.py,deploy-audit.py} "$bundle/"
install -m644 "$root/LICENSE" "$root/THIRD_PARTY_NOTICES.md" "$bundle/"
cp -RP -- "$root/licenses" "$bundle/licenses"
install -Dm644 "$root/vendor/libdeflate-COPYING" "$bundle/vendor/libdeflate-COPYING"
for part in "$bundle/host" "$out" "$bundle/licenses"; do
    (cd "$part"; find . -type f ! -name SHA256SUMS -printf '%P\n' | LC_ALL=C sort | xargs -d '\n' sha256sum >SHA256SUMS)
done
(cd "$bundle"; sha256sum runtime/SHA256SUMS host/SHA256SUMS licenses/SHA256SUMS deploy.sh migrate-layout.py deploy-audit.py LICENSE THIRD_PARTY_NOTICES.md vendor/libdeflate-COPYING > SHA256SUMS)
echo '[5/6] Verifying payload and checking Waydroid test environment'
bash "$bundle/deploy.sh" verify "$bundle"
skip=
if ! command -v waydroid >/dev/null; then skip='Waydroid not installed'
elif [[ $(waydroid --version 2>/dev/null) != 1.6.3 || ! -f /var/lib/waydroid/waydroid.cfg ]]; then skip='no matching initialized Waydroid 1.6.3'
elif ! python3 -c 'import configparser; c=configparser.ConfigParser(interpolation=None); c.read("/var/lib/waydroid/waydroid.cfg"); raise SystemExit(c.get("waydroid","arch",fallback="") != "x86_64")'; then skip='unsupported Waydroid image architecture'
elif [[ ! -c /dev/dxg || ! -r /usr/lib/wsl/lib/libd3d12.so || ! -S /mnt/wslg/runtime-dir/wayland-0 ]]; then skip='WSLg/D3D12 unavailable'
elif ! timeout 8 waydroid status 2>/dev/null | grep -Eq '^Container:[[:space:]]+RUNNING'; then skip='Waydroid container not running'
fi
if [[ -n $skip ]]; then echo "SKIP GPU offscreen test: $skip (not a display pass)."
else
    cc -O2 -I"$src" "$root/src/tools/check-shared-texture.c" -L"$egl" "-Wl,-rpath-link,$mb/src/gallium/targets/dri" -l:libEGL.so.1 -ldl -o "$work/check"
    ln -sfn "$out/$gallium" "$stage/d3d12_dri.so"
    LD_LIBRARY_PATH="$out:$egl:/usr/lib/wsl/lib" GALLIUM_DRIVER=d3d12 MESA_LOADER_DRIVER_OVERRIDE=d3d12 \
        LIBGL_DRIVERS_PATH="$stage" "$work/check" "$out/$gallium"
fi
if [[ -e $root/out/build ]]; then
    [[ -d $root/out/build && ! -L $root/out/build && -f $root/out/build/SHA256SUMS ]] || { echo 'Unexpected out/build; move it aside first.' >&2; exit 1; }
    # Preserve the inode so an in-progress report survives replacement of the local build.
    for report in "$root"/out/build/deploy-*-????????-??????-*.log; do
        [[ -f $report && ! -L $report ]] || continue
        ln -- "$report" "$bundle/${report##*/}" || { echo "Cannot retain deployment log: $report. Move it aside and rebuild." >&2; exit 1; }
    done
    mv -T "$root/out/build" "$stage/previous"
fi
if ! mv -T "$bundle" "$root/out/build"; then
    [[ ! -d $stage/previous ]] || mv -T "$stage/previous" "$root/out/build"; exit 1
fi
echo "[6/6] Ready: $root/out/build"
if ((prompt)) && [[ -t 0 ]]; then
    if read -r -p 'Deploy these files to Waydroid now (will restart the graphical session)? [y/N] ' reply && [[ $reply =~ ^([Yy]|[Yy][Ee][Ss])$ ]]; then
        sudo bash "$root/scripts/deploy.sh" "$root/out/build"
    else echo 'Not deployed.'; fi
else echo 'Not deployed (non-interactive or --no-deploy).'; fi
