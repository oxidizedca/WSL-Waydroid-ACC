# 图形运行包：从源码到 Android 进程

[开发者地图](../README.md) · [English](#english)

[构建脚本](../../scripts/build.sh)将可部署文件写入 `out/build/`。其中 `host/SHA256SUMS` 记录 Weston 和宿主工具加载的 EGL/Gallium，`runtime/SHA256SUMS` 记录 Android 图形库、Weston 模块、宿主程序及服务模板。`licenses/SHA256SUMS` 记录第三方许可与 NOTICE 原文；[版权索引](../../THIRD_PARTY_NOTICES.md)随包提供，供离线查阅。下表按加载进程列出 Android 文件。

| 谁加载 | Android 路径 | 源码和职责 |
| --- | --- | --- |
| Vulkan loader | `/vendor/lib64/hw/vulkan.pastel.so` | [分流器](../../src/mesa/dzn/hal/system-router.c)。核对可执行文件后只给 SurfaceFlinger 选择 SF 后端；SystemUI 与 Launcher 选择 UI 后端，其他进程选择 app 后端。UI 后端不可用时回退到 app。 |
| 普通应用、系统 UI、SurfaceFlinger | `/vendor/lib64/hw/acc-dzn-{app,ui,sf}.so` | [按角色分开的窗口与 AHB 代码](../../src/mesa/dzn/roles/)。Launcher 用批次 fence；SystemUI 另用暂存池及私有 HWUI。物理 CLIENT 目标由 SF 发布。 |
| 三个 Vulkan 后端 | `/vendor/lib64/waydroid-acc/vulkan/libvulkan_dzn.so` | [ICD series](../../src/mesa/dzn/patches/series)：依次为推送常量、1.3 能力、缺着色器缓存恢复、内部派发、命令缓冲工作区、设备工作区支持。补丁序列包含所用的 Ika 改动。[当前 ASTC HAL](../../src/mesa/dzn/hal/narrow.c) 按图像拥有 LUT、管线、压缩块和临时缓冲。上传堆、共享 LUT 和暂存复用的改进方向见 [Vulkan 模块](VULKAN.md)。 |
| Composer 服务 | `/vendor/lib64/hw/hwcomposer.waydroid.so` → 同目录 `hwcomposer.phase-parent.so` → `hwcomposer.vendor-base.so` | [固定相位代理](../../src/android/hwc/phase.c) → [加速包装器](../../src/acc/adapter.c) → 已配置镜像的 vendor HWC。 |
| Android 平台 | `/system/bin/surfaceflinger`、`/system/lib64/libgui.so` | [平台代次交接补丁](../../src/android/surfaceflinger/frameworks-native.patch)与[镜像专用 RGBA 光标修补](../../misc/cursor-rgba/README.md)。生产者只有提交了匹配的代次和完成约束才能使用独立视图。 |
| SystemUI 包装入口 | `/system/bin/acc-systemui-hwui`、`/system/lib64/acc-systemui/libhwui.so` | [包装脚本](../../src/android/ui/acc-systemui-hwui)单独装载带 [Ganesh 全屏 CLEAR 证明](../../src/android/ui/skia-full-clear.patch)的 libhwui；其余应用仍使用平台库。 |

### 从源码构建到首次启动

1. 在 WSL 的 Linux 文件系统中准备构建缓存；仓库可位于 Windows 挂载盘。先 `git lfs pull`，按[构建依赖](../../README.md)安装工具，然后运行 `JOBS=4 bash scripts/build.sh --no-deploy`。它构建 GLES/Gallium、Weston、两层 HWC、宿主工具、三个 Vulkan HAL、分流器以及 Mesa 26.3.0 ICD。HAL 的 LUT 工具来自 26.0.8。输出在 `out/build/`。
2. **从源码另编平台组件**需要匹配镜像的完整 Android x86_64 构建树。在已加载 Android 构建环境并选择产品的同一 shell 中回到本仓库根目录，将下面三处路径替换为同一棵 Android 源码树：

   ```bash
   bash scripts/components/build-platform.sh check "/path/to/android-source"
   bash scripts/components/build-platform.sh prepare "/path/to/android-source"
   bash scripts/components/build-platform.sh build "/path/to/android-source"
   ```

   脚本核对 frameworks/native 和 external/skia 的提交，对两个独立子树各应用一份合并补丁，只构建 surfaceflinger / libhwui，输出到 `out/platform/`。libgui 的修改流程见上表。常规构建直接使用 [prebuilts 中的配套文件](../../prebuilts/acc/waydroid-x86_64-qpr2/)。
3. 从仓库根目录运行 `bash scripts/deploy.sh verify out/build` 校验产物，再用 `sudo bash scripts/deploy.sh plan out/build` 只读预检目标；`sudo bash scripts/deploy.sh out/build` 经确认后备份、部署并验收。使用解压后的 Release 时，在产物目录中运行包内的 `./deploy.sh`，即可省略目录参数。
4. **首次安装**：在匹配的原版镜像使用 `stock-check → plan → 自动安装`。可重复生成 HWC 底座和 mapper，依赖从本发行版及 WSL DriverStore 读取；[镜像哈希、命令与设备接线](../../README.md#3-部署流程)。已配置实例继续使用升级入口。
5. 该配置的**有效属性**为 `ro.hardware.vulkan=pastel`、`ro.hardware.egl=angle`、`ro.hardware.gralloc=default`；参考设备的 GBM 节点为 `/dev/dri/card1`，实际节点由部署器识别。升级入口仅管理 `ro.zygote.disable_gl_preload=true`、`debug.hwui.renderer=skiavk`、`debug.renderengine.backend=skiavkthreaded`、`debug.acc.hwc.phase=2` 与 SystemUI 的 `wrap`。系统合成使用 Vulkan，请求 GLES 的应用继续使用 GLES。

<a id="english"></a>

# Graphics release: source to process

The [build script](../../scripts/build.sh) writes a deployable tree to `out/build/`. The `host/SHA256SUMS` manifest covers the EGL/Gallium libraries loaded by Weston and the host helpers; `runtime/SHA256SUMS` covers Android drivers, Weston modules, executables and service templates. The `licenses/SHA256SUMS` manifest covers third-party licenses and NOTICE texts. The [copyright index](../../THIRD_PARTY_NOTICES.md#english) accompanies the package for offline reading. Android destination names are listed in the table above.

- **Routing:** The public pastel HAL selects SF by executable, UI by SystemUI/Launcher process name and app otherwise. The UI role falls back to app if unavailable. Both UI clients use batch fences; only SystemUI loads the private patched HWUI via its wrapper. The SF role publishes physical CLIENT targets. Fixed-phase HWC wraps the accelerated parent which delegates to the configured vendor base.
- **Source and patch order:** Run `git lfs pull` and `JOBS=4 bash scripts/build.sh --no-deploy`. This builds Weston, guest Gallium, host helpers, both HWC layers, the dispatcher, three HALs and the ICD. The [six patches](../../src/mesa/dzn/patches/series) apply in order to bundled Mesa 26.3.0; Mesa 26.0.8 supplies HAL LUT-generation tools. Required Ika changes are included. Upload-heap tuning remains a candidate. The shipping ASTC HAL owns LUTs, pipelines and scratch per image. See the [Vulkan guide](VULKAN.md#english) for proposed LUT and scratch reuse.
- **Platform rebuild:** In a matching complete x86_64 Android build tree, source the platform build environment and select the correct lunch target. Return to the ACC checkout root in that shell and replace all three example paths with the same Android source tree:

   ```bash
   bash scripts/components/build-platform.sh check "/path/to/android-source"
   bash scripts/components/build-platform.sh prepare "/path/to/android-source"
   bash scripts/components/build-platform.sh build "/path/to/android-source"
   ```

   These commands validate the two upstream commits, apply the separate native/Skia patches, build SF and HWUI, and export to `out/platform/`. For libgui see the [image-specific cursor procedure](../../misc/cursor-rgba/README.md#english). The standard build takes its [image-matched inputs from prebuilts](../../prebuilts/acc/waydroid-x86_64-qpr2/).
- **Install:** Both local builds and Releases use one artifact directory. From the checkout root, run `bash scripts/deploy.sh verify out/build` for offline checks and `sudo bash scripts/deploy.sh plan out/build` for read-only target checks. Run `sudo bash scripts/deploy.sh out/build` to confirm, back up, install or upgrade, and validate. Inside an extracted Release, use its `./deploy.sh` and omit the artifact directory. See [deployment](../../README.en.md#3-deployment). The target must supply its own WSL/adapter libraries, guest dependencies and working device nodes. The upgrade path preserves image-specific hardware selectors; it manages Zygote GL preload, the two Vulkan renderers, HWC phase and SystemUI wrapper. GLES applications continue to use GLES.
