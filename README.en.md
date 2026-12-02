# WSL-Waydroid-ACC

[简体中文](README.md) | English

## 1. Overview

**WSL-Waydroid-ACC is an alpha integration project for running x86_64 Waydroid on WSL2.** It builds on an existing Waydroid installation so Android apps can use the Windows host GPU and appear on the Windows desktop. The repository also brings together window management, input, debugging tools and optional ARM64 app support. Start with a WSL distribution and a Waydroid system image.

Developed with DeepSeek V4.1 Flash 1017 and GPT-6.2 Astra. ACC replaces Android graphics libraries; apps that check system integrity can detect the changes.

| Component | What it provides |
| --- | --- |
| GPU acceleration and desktop integration | Mesa D3D12 renders on the Windows host GPU. Eligible frames reach a nested Weston compositor through shared textures. The runtime package also provides window size and aspect-ratio controls, mouse-to-touch input, virtual multitouch, ADB forwarding to Windows localhost and lossless PNG screenshots. [Runtime package](https://github.com/oxidizedca/WSL-Waydroid-ACC/releases) · [Integration details and tests](docs/README.md#english) |
| ARM64 app compatibility (optional) | Digitalis lets x86_64 Waydroid run ARM64 applications. The current version uses CC1, short-leaf inlining, address-arithmetic leaves and an RCX shift optimization. It installs separately through the Waydroid overlay and does not require KernelSU. [Deployment package](prebuilts/digitails/) · [Source patches and guide](misc/digitails/README.md#english) |
| Android system tuning (optional) | A KernelSU module enables on-demand shader compilation in SurfaceFlinger to reduce memory use. The module targets the matching stock SurfaceFlinger build. [Module behavior and supported build](docs/misc/SF-PREWARM.md#english) |

Prebuilt ACC runtime packages are distributed through [GitHub Releases](https://github.com/oxidizedca/WSL-Waydroid-ACC/releases); see [Deployment](#3-deployment). Neither the source tree nor the NDK is needed after installation.

[Graphics release: files, build order, role routing and limits of stock-image installation](docs/core/RELEASE.md#english).

## 2. Project documentation

Start with the [developer module map](docs/README.md#english) for what changed relative to upstream.

- **Follow a frame:** [EGL/GLES and Mesa](docs/core/GLES-MESA.md#english) → [buffer and broker](docs/core/FRAME-BROKER.md#english) → [HWC and nested Weston](docs/core/DISPLAY.md#english).
- **System Vulkan:** [DZN HAL/ICD](docs/core/VULKAN.md#english) and [SurfaceFlinger/HWUI](docs/core/SYSTEM-RENDERING.md#english) describe window presentation and system composition, with measurements for each.
- **App compatibility:** distinguish [Digitalis translation](docs/misc/DIGITALIS.md#english) from [video/bitmap interoperability](docs/core/VIDEO-BITMAP.md#english).
- Windows tooling: [ADB forwarding](docs/misc/ADB.md#english) · [virtual touch](docs/misc/WINDOW-INPUT.md#english) · [lossless screenshots](docs/misc/SCREENCAP.md#english).
- [GPU warning at boot](docs/misc/GPU-BOOT-WARNING.md#english)

## 3. Deployment

Download the **ACC runtime** from [GitHub Releases](https://github.com/oxidizedca/WSL-Waydroid-ACC/releases). The archive contains:

```text
.
├── deploy.sh                  # Verify, install, upgrade or restore
├── deploy-audit.py            # Confirmation and file change reports
├── migrate-layout.py          # Migrate a legacy installation
├── SHA256SUMS                 # Installer, top-level notices, libdeflate COPYING and three submanifests
├── LICENSE                    # Project license
├── THIRD_PARTY_NOTICES.md     # Component copyright, license and NOTICE index
├── licenses/                  # Third-party license and NOTICE texts, including Android NOTICE.xml.gz
│   └── SHA256SUMS             # Hash of each file under licenses/ (excluding the manifest itself)
├── vendor/libdeflate-COPYING  # Original copyright and license for the PNG compressor
├── host/                      # WSL host EGL/Gallium and host/SHA256SUMS
└── runtime/                   # Drivers, platform files, tools, service templates and runtime/SHA256SUMS
```

Supply the Waydroid images separately.

Check [prebuilt kernel](prebuilts/kernel) for WSL kernel and module disk.

[Digitalis](prebuilts/digitails/README.md#english) and [KernelSU](prebuilts/kernelsu/README.md#english) are optional components with separate installers.

### Extract and verify the ACC runtime

Extract the ACC runtime, change to the directory containing `deploy.sh`, and run `bash deploy.sh verify`.

`verify` checks the top-level manifest offline, then checks every file in `host/`, `runtime/` and `licenses/`. A missing required notice or a checksum mismatch fails verification. Distribute the entire `out/build/` tree in a Release. **Continue only if verification passes**, and run the following commands from the directory containing `deploy.sh`. For an existing complete ACC installation, go straight to [Install or upgrade ACC](#install-or-upgrade-acc).

### Install deployment dependencies (Ubuntu 26.04)

The first-install reference environment is **x86_64 Ubuntu 26.04, systemd, WSLg and an AMD WSL driver**. Other GPUs, images and 32-bit drivers have not been validated.

Enable the Ubuntu `universe` repository. On a fresh instance, also add the Waydroid repository following the [official Ubuntu installation instructions](https://docs.waydro.id/usage/install-on-desktops). Install the container manager, matching Weston, image tools and runtime libraries copied into Android:

```bash
sudo apt update
sudo apt install waydroid=1.6.3 'weston=14.0.2-*' \
  python3 coreutils systemd udev lxc iproute2 binutils e2fsprogs erofs-utils kmod procps util-linux \
  libdisplay-info3 libdrm2 libexpat1 libudev1 libzstd1 \
  libssl3t64 libgcc-s1 libstdc++6 zlib1g
```

The installer expects Waydroid `1.6.3`, Weston `14.0.2` and Python ≥3.11. GNU `objcopy` comes from `binutils`; `debugfs` and `dump.erofs` come from `e2fsprogs` and `erofs-utils`, respectively.

**Host and kernel:** Use a Windows driver with WSL D3D12 and a matching WSL kernel and module disk with Binder, dxgkrnl and VKMS. Check the character device `/dev/dxg` and the Wayland socket `/mnt/wslg/runtime-dir/wayland-0`. If VKMS is modular, load it at distribution startup. See [WSL kernel and devices](#61-wsl-kernel-and-devices).

The installer identifies the VKMS primary node by DRM debugfs and device number. `plan` reports the permission change (for example, `0660 → 0666`). Installation grants local users read/write access to this virtual display and adds a udev rule matching its sysfs parent so the mode survives device recreation. With multiple VKMS devices, select one using `ACC_VKMS_CARD`.

### Prepare the stock images (new instances only)

Follow [Method 1 in the WayDroid-ATV 20260717 release](https://github.com/WayDroid-ATV/waydroid-builds/releases/tag/20260717) to download the GAPPS system and MAINLINE vendor images through the Android 16 QPR2 OTA channels. This method does not require copying images to `/etc/waydroid-extra/images/`. **Skip both commands if stock Waydroid is already installed this way.**

```bash
sudo waydroid init -f -c https://waydroid-atv.github.io/ota/a16-qpr2/system -v https://waydroid-atv.github.io/ota/a16-qpr2/vendor -r lineage -s GAPPS
sudo waydroid upgrade
```

| Uncompressed stock image | SHA-256 |
| --- | --- |
| `system.img` (EROFS) | `582629757cb379f3e6699d1681e3358d2c6f82cf08b8ce1f1c1584e22d409aff` |
| `vendor.img` (ext filesystem) | `63e002329543ef42a67cc6cfcd40655060ccdd6d00f87bbcc7510683cf07cf72` |

The OTA URLs select channels, not a release date. Stop if a newer image fails verification. To obtain the exact pair, use Method 2 from the same release on a new instance, select **20260717 x86_64 GAPPS system + MAINLINE vendor**, and verify again.

Boot stock Android once as the regular user who will run Waydroid. Wait for the desktop and for `~/.local/share/waydroid/data/system/packages.list` to appear. Back in the extracted ACC directory, check the images and host libraries. This generates and checks files in a temporary directory without writing to the container:

```bash
bash deploy.sh stock-check
```

### Install or upgrade ACC

Run the following from the same extracted directory. The first command is a read-only preflight that identifies a stock or existing ACC installation. Check that it chose the expected route and save application progress before running the second command: **installation restarts the graphical session**.

```bash
sudo bash deploy.sh plan
sudo bash deploy.sh
```

The installer backs up the files and configuration it replaces. For stock Waydroid it generates the base HWC from the matching images and connects the host driver libraries. A complete ACC installation is upgraded without downloading or reinitializing images. Incomplete installation markers or unknown conflicting files stop deployment. The installer then checks drivers, system properties, services, device nodes and sockets. For later sessions use [`sudo waydroid-acc-start`](#4-launcher).

**What you see when a command writes files**

- Install, restore and layout migration (`apply`) require WSL root. Without it the script prints the error and the corresponding `sudo` command in the terminal, before creating a log. With root it lists the managed directories and system entry points, then asks `Continue? [y/N]`. Only `y` or `yes` proceeds; Enter or end of input cancels without creating a log.
- After confirmation, stdout and stderr remain visible in the terminal. At the end the script prints `SUCCESS` or `FAILED`, the exit code and the log path. If the installer succeeded but the final report failed, inspect the log before repeating the install.
- A unique `deploy-<component>-<time>-<random>.log` is written **beside the invoked installer**. It records output, exit status and the changes remaining in managed paths, including additions, removals, permissions, link targets and file hashes. Read-only commands such as `verify`, `plan` and `restore-check` neither prompt nor create a deployment log. Local rebuilds keep existing logs in `out/build/`; omit them from Releases.

**Installed layout:** WSL stores runtime files, component backups and Weston/session logs under `/var/lib/waydroid-acc/{runtime,backups,logs}/`. Android loads its private drivers from `/vendor/lib64/waydroid-acc/{gles,vulkan}/`; sockets and writable caches use `/data/local/tmp/waydroid-acc/`. Systemd units and Android HAL entry points remain at their platform discovery paths.

To upgrade a legacy layout, run the following from the extracted runtime package as the regular Waydroid session user; `sudo` elevates only the individual commands. Preview the moves first. Save work, stop the container and graphics services, apply the migration, then deploy the new runtime package as above. Pre-migration snapshots retain their referenced releases; use the **new** installer to restore them.

```bash
sudo python3 ./migrate-layout.py plan --user "$(id -un)"
sudo systemctl stop waydroid-acc-touch waydroid-container waydroid-acc-input waydroid-acc-consumer waydroid-acc-weston
sudo python3 ./migrate-layout.py apply --user "$(id -un)"
```

**Retention and restore:** The backup name identifies **what it restores**. An installation from stock creates `deploy.stock.<8 random characters>` to restore stock Waydroid. An upgrade from ACC creates `deploy.acc.<8 random characters>` to restore the pre-upgrade ACC installation. After a verified upgrade, the installer keeps the stock backup, the latest pre-upgrade backup, and only the active and previous host releases. Legacy `deploy.<8 random characters>` backups still work at their original paths; their type is determined from the saved files.

Replace the example directory in **both** commands with the exact backup path printed at install time. The first command only checks it; the second restores it.

```bash
sudo bash ./deploy.sh restore-check "/var/lib/waydroid-acc/backups/acc/deploy.stock.XXXXXXXX"
sudo bash ./deploy.sh restore "/var/lib/waydroid-acc/backups/acc/deploy.stock.XXXXXXXX"
```

A successful restore leaves the graphical session stopped and removes the consumed backup, obsolete upgrade snapshots, and unreferenced managed releases. Restoring the previous ACC version preserves the stock backup. A failed restore does not rotate backups. If a backup is incomplete or fails verification, the installer reports it for manual inspection.

For overrides that the installer reads from the environment, pass the value **on that command only**. Run these examples from the extracted runtime directory and replace the example values. For the last three rows, omit `plan` to install with the same selection.

| Situation | Command |
| --- | --- |
| Offline check of images in another directory | `ACC_IMAGES_DIR="/path/to/images" bash ./deploy.sh stock-check`. Installation uses the image path in the target’s `waydroid.cfg`. |
| Already in a WSL root shell | `ACC_SESSION_USER="username" bash ./deploy.sh plan`. Specify the non-root user who completed the first stock boot. |
| Multiple AMD driver directories | `sudo env ACC_AMD_UMD_DIR="/usr/lib/wsl/drivers/driver-folder/umd-folder" bash ./deploy.sh plan`. Use the candidate directory containing both `amdxc64.so` and `libamdenc64.so`. |
| Multiple VKMS devices | `sudo env ACC_VKMS_CARD=/dev/dri/cardN bash ./deploy.sh plan`. Replace `cardN` with the selected node; the installer verifies its identity. |

### How the installer connects the stock images and WSL drivers

| Component | What is installed and why |
| --- | --- |
| HWC base | Read `/lib64/hw/hwcomposer.waydroid.so` from the stock vendor image with `debugfs`. After verifying the hash and instruction, change `mov eax,3` to `mov eax,1` at file offset `0x406ad` (the changed byte is at `0x406ae`). This selects the gralloc branch matching minigbm metadata. GNU `objcopy` rewrites non-loadable ELF metadata without changing the SONAME. The resulting `/vendor/lib64/hw/hwcomposer.vendor-base.so` must hash to `942fad47d8372ea1eb6873a8ccad0954d91592b0fc6137d8eff2f638043f1a29`. |
| Allocator and stock GLES | Install stock `gralloc.minigbm.so` as `gralloc.default.so`, adjust the paired mapper's gralloc name selection and verify the generated hash. Extract the three original ANGLE libraries read-only from EROFS with `dump.erofs`. Their `*_orig.so` aliases preserve the stock entry points while the normal names load the packaged wrappers. |
| WSL userspace | Copy `libdxcore.so`, `libd3d12.so` and `libd3d12core.so` from `/usr/lib/wsl/lib/`, the selected AMD user-mode driver and the Ubuntu dependencies into both loader trees: `/vendor/lib64/waydroid-acc/gles/` for GLES and `/vendor/lib64/waydroid-acc/vulkan/` for Vulkan, including their `mesa/` and `wsl_drivers/` directories. GLES also gets EGL, Gallium and DRI aliases. Private driver libraries come from the target host at install time. Refresh the guest copies when the Windows driver changes. |
| Devices and selectors | Preserve existing LXC bindings, adding only missing nodes: `/dev/dxg` for GPU access and the selected VKMS card for Android display allocation. An existing bind of `/dev/dri` already covers the card. The installer sets `ro.hardware.egl=angle`, `ro.hardware.vulkan=pastel`, `ro.hardware.gralloc=default` and `gralloc.gbm.device` to the detected card. Recheck the node and driver copies after changing images, devices or LXC configuration. |

[Image bootstrap](src/services/stock-bootstrap.py) · [Installer and runtime checks](scripts/deploy.sh). After changing the Windows GPU driver, check the driver copies in both guest loader trees and test the applications that use them.

## 4. Launcher

After deployment, run `sudo waydroid-acc-start` in WSL to start or restart the installed version. The [launcher](src/services/waydroid-acc-start) runs independently of the source checkout. Use `waydroid-acc-start --help` to list its options.

**Window, resolution and input:**

- `-w` / `--weston`: window mode (default: freely resizable; `fix`: locked size; `ratio`: letterboxed aspect-ratio scaling).
- `-r` / `--resolution`: Android content area resolution (default `1920x1080`), excluding the Weston title bar, borders and Windows DPI scaling.
- `-m` / `--mouse`: mouse mode (default `pointer`; `touch` maps left-drag and `Ctrl`+drag to touch/pinch).

Combine options in any order. Each invocation restarts the session with the selected options for that session.

| WSL command | Behavior |
|---|---|
| `sudo waydroid-acc-start` | Start at `1920×1080` with Weston's usual free resizing. |
| `sudo waydroid-acc-start -r 1600x900` | Start at `1600×900`; still freely resizable. |
| `sudo waydroid-acc-start -w fix -r 1280x720` | Fix the content area at `1280×720` (movable and closable; ordinary edge drags do not resize it). |
| `sudo waydroid-acc-start --weston ratio --resolution 1280x720` | Keep Android at `1280×720`; center it inside a resizable outer window at its original aspect ratio with black bars. |
| `sudo waydroid-acc-start -m touch` | Emulate touch with the left mouse button (single-finger drag and `Ctrl`+drag pinch); omit or use `-m pointer` for normal mouse input. |

**`-m touch` gesture rules:**
- Inside the Android content area, left-click and drag act as one touch contact; hover, right-click and wheel (including `Ctrl`+wheel) emit no mouse events.
- Hold either `Ctrl` key, press the left button, and drag at least **4 content pixels** to pinch around **the center of the Android content** (excluding letterbox bars): one contact follows the cursor and the other mirrors it across the center (drag inward to pinch, outward to spread).
- A stationary `Ctrl`-click sends no touch; releasing `Ctrl` or the mouse button ends the gesture.

**Resolution and scaling notes:**
- Use `WIDTHxHEIGHT` with integer axes from `128` to `8192`. Aspect ratio follows `-r` rather than a hard-coded 16:9.
- Fixed mode requests a normal-window size lock via `xdg-shell`; forced snapping and cross-monitor DPI depend on WSLg. Scaling uses the GL viewport of a single EGL window without readback, redrawing the full frame at non-native sizes instead of reusing native damage rectangles.
- Virtual touch axes track the startup size. Shared textures are checked against the [buffer layout](docs/core/FRAME-BROKER.md#english); the [fast PNG encoder](docs/misc/SCREENCAP.md#english) uses the actual capture dimensions, independently of the startup resolution. The current version ships the custom Wayland backend and disables the Weston top panel. [Window and input verification](docs/misc/WINDOW-INPUT.md#english)

Deployment starts the container once to verify the display stack. On success it disables boot-time startup of `waydroid-container.service` without stopping the current session. Opening WSL alone will not start Weston via `multi-user.target`; run `sudo waydroid-acc-start` when you want the UI.

## 5. Test results

### Test environment

The table identifies the host, container image, rendering backend and ARM64 compatibility components used for testing.

| Component | Measured version or configuration |
|---|---|
| Windows | Windows 11 Pro Insider Preview, x64, OS build `29708.1003` |
| GPU / Windows driver | AMD Radeon RX 7900 XTX, display driver `32.0.32029.2010` |
| WSL / WSLg | WSL `3.0.5.0`, distribution in WSL 2 mode; WSLg `1.0.79` |
| WSL distribution | Ubuntu `26.04.1 LTS` (Resolute Raccoon), x86_64 |
| WSL kernel | Current `uname -r`: `7.3.4-microsoft-standard-WSL2`; `.wslconfig` selects the matching [kernel and modules disk](prebuilts/kernel/README.md#english); the bundled kernel reported by `wsl --version` was `6.18.58.1-1` |
| Waydroid | `1.6.3`, container vendor type `MAINLINE` |
| Waydroid image | Android 16, LineageOS 23.2, `ro.lineage.version=23.2-20260717-UNOFFICIAL-WayDroidATV-waydroid_x86_64`. OTA channel `a16-qpr2`, `GAPPS` system image, security patch `2026-07-01` |
| GLES configuration in the game benchmark | SurfaceFlinger reported `D3D12 (AMD Radeon RX 7900 XTX)`, OpenGL ES 3.1, Mesa 26.0.8. Nested Weston 14.0.2. |
| ARM64 app compatibility | The test environment uses the [Digitalis translator (CC1 + short-leaf)](misc/digitails/README.md) and MuMu’s ARM64 guest library at `/system/lib64/arm64/libnativebridge.so`. Obtain the MuMu library from your own emulator installation. |

### Performance

These measurements were taken on kernel `7.2.8-microsoft-standard-WSL2`. Each game was sampled for 120 s at 0.5 s intervals. Android reported a physical output of 1920×1080; each run contributed about 119.5 s of valid foreground game-layer data.

| Game (versionCode) | Average FPS | 1% low FPS | Mean WSL CPU | Waydroid working set, mean / peak (GiB) |
|---|---:|---:|---:|---:|
| Blue Archive (474931) | 56.62 | 13.94 | 11.01% | 4.63 / 4.69 |
| Arknights (210) | 56.71 | 23.59 | 15.98% | 6.78 / 7.43 |
| Limbus Company (494) | 40.73 | 6.94 | 19.89% | 5.55 / 5.63 |

FPS is measured at the point where Android game buffers become ready. The 1% low is the reciprocal of the mean duration of the slowest 1% of complete frame intervals. CPU is for all of WSL on a 0–100% scale; memory is the estimated working set of Waydroid and its host services, excluding inactive file cache.

Blue Archive includes loading into battle: the two single-digit sampling windows occurred around 87 s and remain in the figures.

#### Game screenshots

| Blue Archive | Arknights | Limbus Company |
|:---:|:---:|:---:|
| [![Blue Archive screenshot](docs/preview/BlueArchive.png)](docs/preview/BlueArchive.png) | [![Arknights screenshot](docs/preview/Arknights.png)](docs/preview/Arknights.png) | [![Limbus Company screenshot](docs/preview/LimbusCompany.png)](docs/preview/LimbusCompany.png) |

## 6. Build instructions

### Repository layout

| Directory | Contents |
| --- | --- |
| [src/](src/) | Android ABI bridge, GLES and HWC (`acc/`); platform patches (`android/`); Mesa and Weston changes; host services, tools and headers. The [launcher and service templates](src/services/) live here. |
| [scripts/](scripts/) | [Build](scripts/build.sh) and [deploy](scripts/deploy.sh) entry points, with component builds, code generation and toolchain setup in separate subdirectories. |
| [vendor/](vendor/) · [toolchains/](toolchains/source.txt) | Pinned upstream archives and the download manifest for build tools. |
| [prebuilts/](prebuilts/README.md) | Image-matched inputs for the ACC build; separate Digitalis and KernelSU installers and the shader module ZIP. |
| [misc/](misc/) | Patches, source and maintenance guides for individual features. |
| [docs/](docs/README.md#english) | Core implementations in `core/`, feature summaries in `misc/`, screenshots in `preview/`. |
| [licenses/](licenses/) | Third-party license texts, indexed in [Third-party notices](THIRD_PARTY_NOTICES.md). |

### Upstream sources used by the current version

`scripts/build.sh` unpacks the bundled Mesa and Weston sources and applies local files from [src/mesa/](src/mesa/) and [src/weston/](src/weston/). Use the commits below to check out upstream originals and compare changes. The actual build inputs are the repository's archives and overlays. [Archive SHA-256 manifest](vendor/SHA256SUMS) · [Build script](scripts/build.sh)

| Upstream | Tag / commit | Used for |
|---|---|---|
| Mesa Dozen | `mesa-26.3.0` → `0a6fa60a` | [ICD patch series](src/mesa/dzn/patches/series) |
| Mesa | `mesa-26.0.8` → `60e95b787857afbc9a00b693b91c0d9c8923a430` | Gallium D3D12, texture export and synchronization. The commit in the original archive matches the tag. [Commit](https://gitlab.freedesktop.org/mesa/mesa/-/commit/60e95b787857afbc9a00b693b91c0d9c8923a430) |
| Weston | `14.0.2` → `015b3b4d4c05da44a22349ea6e651d1a8f678c59` | Modified `libweston-14.so.0`, `gl-renderer.so` and private `wayland-backend.so`. Host Weston package: `14.0.2-5`. [Commit](https://gitlab.freedesktop.org/wayland/weston/-/commit/015b3b4d4c05da44a22349ea6e651d1a8f678c59) |
| BLAKE3 | `1.8.2`; archive commit `df610ddc3b93841ffc59a87e3da659a15910eb46` | 32-byte broker CPU-mirror digest. Builds C and x86-64 assembly directly from the bundled upstream crate; no Cargo, network or runtime BLAKE3 shared library. The archive contains upstream licenses. [Commit](https://github.com/BLAKE3-team/BLAKE3/commit/df610ddc3b93841ffc59a87e3da659a15910eb46) |
| libdeflate | [v1.23](https://github.com/ebiggers/libdeflate/tree/v1.23); SHA-256 in the [vendor manifest](vendor/SHA256SUMS) | Only the sources needed for x86-64 compression and checksums are built into the Android PNG encoder; no runtime shared library. [License](vendor/libdeflate-COPYING) |
| Microsoft DirectX-Headers | System headers: `v1.619.1` → `9e393d6d8a3b30dcc6f2806ef604ec16a27b0d7e`, Ubuntu package `1.619.1-1` | Mesa's Meson log confirms pkg-config selected the system headers. The Mesa archive also contains fallback checkout `v1.618.1` (`64c650b0c6642ab0f3cdf674e38401e02ccd2460`). [System commit](https://github.com/microsoft/DirectX-Headers/commit/9e393d6d8a3b30dcc6f2806ef604ec16a27b0d7e) · [Bundled commit](https://github.com/microsoft/DirectX-Headers/commit/64c650b0c6642ab0f3cdf674e38401e02ccd2460) |
| Wayland | `1.24.0` → `736d12ac67c20c60dc406dc49bb06be878501f86` | Android HWC uses the bundled client headers, verified against Ubuntu `libwayland-dev 1.24.0-2`. The client protocol code identifies `wayland-scanner 1.24.0`; the Weston side is generated from this project's XML at build time. [Commit](https://gitlab.freedesktop.org/wayland/wayland/-/commit/736d12ac67c20c60dc406dc49bb06be878501f86) · [Shared-texture protocol](src/weston/texture.xml) |
| wayland-protocols | `1.47` → `88223018d1b578d0d8869866da66d9608e05f928` | Standard protocols used by Weston; Meson detected Ubuntu `1.47-1`. [Commit](https://gitlab.freedesktop.org/wayland/wayland-protocols/-/commit/88223018d1b578d0d8869866da66d9608e05f928) |
| Android NDK | `r27c`, revision `27.2.12479018` | Android x86_64 toolchain and sysroot, including the ANGLE `EGL/Platform.h` used by `platform.cpp`. No separate ANGLE source checkout. [NDK checksum](toolchains/source.txt) |

**Android HAL and window headers.** `src/include/hardware/{hardware,gralloc,fb}.h` and `src/include/cutils/native_handle.h` originally came from the AOSP GitHub mirror's `main` branch; no commit was pinned at download time. The examples below match the indicated `android16-qpr2-release` files byte for byte. Other compatibility headers are locally trimmed. See the test environment for the image version.

| AOSP repository | Comparison commit | Files verified |
|---|---|---|
| `platform/hardware/libhardware` | [`67b44bb0f7d1df962e737cfe9baf716bab45792e`](https://android.googlesource.com/platform/hardware/libhardware/+/67b44bb0f7d1df962e737cfe9baf716bab45792e) | [hwcomposer.h](src/acc/hardware/hwcomposer.h), [hwcomposer_defs.h](src/acc/hardware/hwcomposer_defs.h), [gralloc.h](src/include/hardware/gralloc.h) |
| `platform/system/core` | [`e9d1fa3705d7fbd0ac1c942bc4c276161bfbfed1`](https://android.googlesource.com/platform/system/core/+/e9d1fa3705d7fbd0ac1c942bc4c276161bfbfed1) | [native_handle.h](src/include/cutils/native_handle.h), [properties.h](src/include/android_stub/cutils/properties.h) |
| `platform/frameworks/native` | [`fcbde2bcff56ca1d7bec9cabf8bdca5e288bf103`](https://android.googlesource.com/platform/frameworks/native/+/fcbde2bcff56ca1d7bec9cabf8bdca5e288bf103) | [vndk/window.h](src/include/android_stub/vndk/window.h), [nativebase.h](src/include/android_stub/nativebase/nativebase.h) |
| `platform/system/logging` | [`58dac317ea08b8f275ebd01ce864acab2de30b93`](https://android.googlesource.com/platform/system/logging/+/58dac317ea08b8f275ebd01ce864acab2de30b93) | [log.h](src/include/android_stub/log/log.h), [log_id.h](src/include/android_stub/log/log_id.h) |

**Runtime versions.** Waydroid container manager `1.6.3` corresponds to `5b7e2e71be3f6bfaaaab3b461251dacaf1ce4991`. The graphics adapter loads `hwcomposer.vendor-base.so` generated from the stock vendor HWC at runtime. Its exact source commit is unknown; deployment pins the binary by SHA-256: `942fad47d8372ea1eb6873a8ccad0954d91592b0fc6137d8eff2f638043f1a29`. See [Test environment](#test-environment) for the full LineageOS image ID. [Waydroid commit](https://github.com/waydroid/waydroid/commit/5b7e2e71be3f6bfaaaab3b461251dacaf1ce4991) · [HAL loading](src/acc/adapter.c) · [Deployment checks](scripts/deploy.sh)

The reference WSL kernel uses `ZoeHao2026/wsl-kernel-7.2.8` at tag `v7.3.4-wsl-kernel.2`, checkout `d090400775412415b0fbcd02433519b88321fff9`. It is based on Linux stable `v7.3.4`, with Microsoft WSL changes ported from `linux-msft-wsl-6.18.58.1` (`a989171929bed4ea681be8d77333845ce1c1732a`). [Kernel port and versions](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/tree/d090400775412415b0fbcd02433519b88321fff9) · [Microsoft WSL kernel commit](https://github.com/microsoft/WSL2-Linux-Kernel/commit/a989171929bed4ea681be8d77333845ce1c1732a)

### 6.1 WSL kernel and devices

`scripts/build.sh` builds userspace components. Offscreen GPU tests require a working WSL D3D12 device. Running Waydroid also requires Binder, graphics buffers, container networking and image mounts. Check these options to reproduce the test configuration (`=y`: built in; `=m`: module).

| Purpose | Test kernel configuration | What to verify |
|---|---|---|
| Host GPU | `CONFIG_HYPERV=y`, `CONFIG_HYPERV_VMBUS=y`, `CONFIG_DXGKRNL=y` | WSL and the container can access `/dev/dxg`; WSL provides `/usr/lib/wsl/lib/libd3d12.so` and `libdxcore.so`. |
| Android IPC and shared memory | `CONFIG_ANDROID_BINDER_IPC=y`, `CONFIG_ANDROID_BINDERFS=y`, `CONFIG_MEMFD_CREATE=y` | `/dev/binderfs` provides Binder devices; the container exposes `/dev/binder`, `/dev/hwbinder` and `/dev/vndbinder`. |
| Graphics buffers and synchronization | `CONFIG_DMA_SHARED_BUFFER=y`, `CONFIG_DMABUF_HEAPS=y`, `CONFIG_DMABUF_HEAPS_SYSTEM=y`, `CONFIG_SYNC_FILE=y` | `/dev/dma_heap/system` exists and can allocate system-memory buffers. |
| DRM devices used by this image | `CONFIG_DRM=y`, `CONFIG_DRM_VKMS=m`, `CONFIG_DRM_VGEM=m` | `vkms` and `vgem` are loaded. `gralloc.gbm.device` points to VKMS at `/dev/dri/card1`; `renderD128` is VGEM. Actual GPU rendering uses `/dev/dxg`. |
| Virtual multitouch | `CONFIG_INPUT=y`, `CONFIG_INPUT_EVDEV=m`, `CONFIG_INPUT_UINPUT=m` (or built in) | Modules must match the kernel. The touch service loads them on demand; no modules-load.d entry is needed. |
| Android images and writable layer | `CONFIG_BLK_DEV_LOOP=y`, `CONFIG_EROFS_FS=m`, `CONFIG_EXT4_FS=y`, `CONFIG_OVERLAY_FS=y` | The system image uses EROFS and vendor uses ext4; a writable overlay is mounted at runtime. |
| LXC and container networking | `CONFIG_NAMESPACES=y` with `UTS_NS`, `IPC_NS`, `USER_NS`, `PID_NS`, `NET_NS`; `CONFIG_CGROUPS=y`, `CONFIG_CGROUP_BPF=y`, `CONFIG_VETH=y`, `CONFIG_BRIDGE=m`, `CONFIG_BRIDGE_NETFILTER=m`, `CONFIG_NF_CONNTRACK=y`, `CONFIG_NF_NAT=y` | The reference configuration uses cgroup v2 and the `waydroid0` bridge. |

A custom kernel must retain WSL Hyper-V and dxgkrnl support. The module VHDX must match the booted kernel. Select the files with `kernel` and `kernelModules` under `[wsl2]` in the Windows user's `.wslconfig`. Stage sampling with ftrace / uprobes also requires `CONFIG_FTRACE=y` and `CONFIG_UPROBE_EVENTS=y`. [Microsoft kernel build instructions](https://github.com/microsoft/WSL2-Linux-Kernel#build-instructions) · [Custom kernel configuration](https://learn.microsoft.com/en-us/windows/wsl/wsl-config)

Check the current kernel and devices in WSL. `/proc/config.gz` requires `CONFIG_IKCONFIG_PROC`.

```bash
uname -r
zgrep -E '^CONFIG_(DXGKRNL|ANDROID_BINDER_IPC|ANDROID_BINDERFS|DMABUF_HEAPS_SYSTEM|SYNC_FILE|DRM_VKMS|DRM_VGEM|EROFS_FS)=' /proc/config.gz
ls -l /dev/dxg /dev/dma_heap/system /dev/binderfs /dev/dri
```

### 6.2 Build dependencies on Ubuntu 26.04 LTS

In Bash on x86_64 Ubuntu, install the host compiler, Mesa/Weston build tools and development packages. `directx-headers-dev` is in Ubuntu's `universe` component; `libwayland-bin` supplies `wayland-scanner`. The Android build uses the automatically prepared NDK r27c (27.2.12479018). [Ubuntu DirectX-Headers package](https://packages.ubuntu.com/source/resolute/directx-headers) · [Build script](scripts/build.sh)

```bash
sudo apt update
sudo apt install git-lfs build-essential binutils meson ninja-build pkgconf bison flex \
  python3 python3-mako python3-packaging python3-yaml directx-headers-dev \
  curl ca-certificates unzip git xz-utils libdrm-dev libelf-dev libexpat1-dev zlib1g-dev libzstd-dev libdisplay-info-dev \
  libwayland-bin libwayland-dev wayland-protocols libudev-dev libinput-dev \
  libevdev-dev libxkbcommon-dev libxcb1-dev libpixman-1-dev libgbm-dev \
  libegl-dev libgl-dev libgles-dev libpng-dev libcairo2-dev libpango1.0-dev \
  libfontconfig-dev libglib2.0-dev liblcms2-dev libssl-dev libsystemd0
```

### 6.3 Build and validation

Run from the checkout root in WSL (a Git clone needs the actual LFS inputs):

```bash
git lfs pull --include="vendor/**,prebuilts/acc/**"
JOBS=4 bash scripts/build.sh
```

1. The script checks Ubuntu build packages first and lists missing packages without installing them.
2. It reads [toolchains/source.txt](toolchains/source.txt), downloads Linux x86_64 NDK r27c and glslang, verifies SHA-256 and extracts into `toolchains/installed/`. Usable installations are reused; downloaded archives are cached in `toolchains/.downloads/`. No sdkmanager setup is needed. On a case-sensitive filesystem the NDK is extracted directly there. On a case-insensitive Windows mount, its Linux headers would collide; the same `toolchains/installed/` entry links to a checkout-specific native WSL cache instead.
3. **`out/build/`** is the deployable output. Its `runtime/` holds the rebuilt drivers, Weston modules, host tools and service templates. The independent host EGL/Gallium pair in `host/` and the three image-specific platform binaries (SurfaceFlinger, libgui and private HWUI) come from [five pinned integration inputs](prebuilts/acc/waydroid-x86_64-qpr2/). The build checks each extracted file against the manifest. See [platform builds](docs/core/RELEASE.md#english) to rebuild platform components separately.
4. Artifact integrity is always checked. A matching, running Waydroid with WSLg and D3D12 also gets the [offscreen shared-texture pixel check](src/tools/check-shared-texture.c). Unsupported environments report a skip; a failed test aborts before deployment.
5. An interactive terminal asks whether to deploy. Only `y` or `yes` invokes the installer with sudo and the absolute output path. The installer then shows the affected paths and asks for its own confirmation before writing. Enter, non-interactive input and `--no-deploy` all leave the system unchanged.

### 6.4 Deploy local build output

The Release and local build use [one installer](scripts/deploy.sh). The artifact directory defaults to the **working directory**, not the script directory. From the checkout root, pass `out/build` explicitly:

```bash
bash scripts/deploy.sh verify out/build       # artifact integrity only
sudo bash scripts/deploy.sh plan out/build    # target and selected route, no restart
sudo bash scripts/deploy.sh out/build         # deploy; restarts the graphics session
# Equivalent: cd out/build && sudo bash deploy.sh
```

Copy the complete `out/build/` directory to the target WSL distribution. The installer uses the supplied artifact path, or the current working directory by default. For stock setup, upgrades and backup restoration, see [Deployment](#3-deployment).

## 7. Viewing logs

**If the container or window does not start**, run these commands in WSL as the user who starts Waydroid. Check the services for the current WSL boot, then consult Weston's own log and the Android session output.

```bash
sudo journalctl -b -n 100 --no-pager -u waydroid-container -u waydroid-acc-weston \
    -u waydroid-acc-input -u waydroid-acc-consumer -u waydroid-acc-touch
tail -n 100 /var/lib/waydroid-acc/logs/weston/weston.log      # Nested Weston: backend, renderer and window
tail -n 100 /var/lib/waydroid-acc/logs/weston/wd_session.log  # User session started by waydroid-acc-start
sudo waydroid log -n 100                   # Waydroid's management log
```

**If Android starts but the UI renders incorrectly or an app crashes**, read the container's logcat from WSL. The first command follows graphics messages live; press `Ctrl+C` after reproducing the issue. The second exports the crash buffer even after the app has exited.

```bash
sudo waydroid shell -- logcat -v threadtime SurfaceFlinger:V DZNWSI:V d3d12shim:V d3d12ldr:V '*:S'
sudo waydroid shell -- logcat -b crash -v threadtime -d > waydroid-crash.log
```

To follow the full Android log from Windows, use the [authorized ADB connection](docs/misc/ADB.md#english):

```powershell
adb connect 127.0.0.1:15555
adb -s 127.0.0.1:15555 logcat -v threadtime
```

## License

Original project material is licensed under the [GNU General Public License, version 3](LICENSE), or (at your option) any later version (`GPL-3.0-or-later`). Third-party components retain their own licenses and copyright notices; see [Third-party notices](THIRD_PARTY_NOTICES.md#english).
