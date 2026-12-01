# 镜像的 GPU 开机误报

[模块地图](../README.md) · [English](#english) · [子项目详细说明](../../misc/gpu-boot-warning/README.md)

## 上游基准

在参考 LineageOS 23.2 / Android 16 测试镜像中，`system_server` 会在 `WayDroidService.onBootPhase(1000)` 阶段检查集成工具、DMA heap 以及图形驱动系统属性，决定是否弹出软件渲染警告。

## 修改原因

原版镜像的判断逻辑将 `ro.hardware.egl=angle` 与 `ro.hardware.vulkan=pastel` 同时成立视为「软件渲染回退」。由于本项目的硬件 GPU 加速栈也沿用了这两个驱动入口名，因此即使 GPU 加速完全正常，开机仍会触发误报弹窗。

## 修改内容

- **定版字符串修补**：通过手动补丁修改目标镜像 `services.jar`（`classes3.dex`）中针对驱动入口名的判断逻辑，消除硬件加速正常时的开机误报。
- **校验与可逆安装**：安装器按整包 SHA-256 精确识别目标镜像的 `services.jar`，备份原件后写入 Waydroid 可写 `overlay_rw`；执行恢复时从只读 `system.img` 重新提取原件写回。

## 仍然存在的问题

- 该判断分支原本也用于提示真实的软件渲染回退；应用本修正后，请通过实际 `SurfaceFlinger` RenderEngine 与渲染设备信息（如 `D3D12 (...)`）确认硬件加速状态。
- 集成工具缺失与 DMA heap 缺失对应的两项独立告警仍保持有效。

## 后续改进方向

- 适配其他 Android 镜像时，需重新核对 `WayDroidService` 的判断逻辑及原版 JAR 哈希。
- 在具备完整系统源码可重新编译的产品树中，应优先改为根据实际的 RenderEngine 后端和硬件设备能力进行判定，而非硬编码驱动入口名。

---

<a id="english"></a>

# Image-specific GPU boot warning

[Module map](../README.md#english) · [Detailed guide](../../misc/gpu-boot-warning/README.md#english)

## Upstream baseline

In the reference LineageOS 23.2 / Android 16 image, `system_server` runs `WayDroidService.onBootPhase(1000)` to check integration tools, the DMA heap and graphics driver properties.

## Why change it?

The stock check treats `ro.hardware.egl=angle` together with `ro.hardware.vulkan=pastel` as a software-rendering fallback. Because the hardware-accelerated stack reuses those same entry names, a working GPU still triggers the boot warning.

## What changed?

- **Targeted JAR patch**: Patches the driver-name predicate in the target image’s `services.jar` (`classes3.dex`) so hardware-accelerated boots no longer trigger the false warning.
- **Hash-verified overlay install**: The installer matches the stock JAR by SHA-256, backs up the active file and writes to `overlay_rw`; restore extracts the original JAR from the read-only `system.img`.

## Remaining limitations

- The same check can also flag genuine software fallback; after patching, verify actual acceleration via RenderEngine and device status.
- The separate checks for integration tools and the DMA heap remain active.

## Next steps

- Re-verify the predicate and stock JAR hashes when porting to another image.
- In a source-rebuilt product tree, check actual backend and device capabilities instead of matching driver names.
