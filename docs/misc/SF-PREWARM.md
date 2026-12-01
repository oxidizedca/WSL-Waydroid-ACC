# 可选系统模块：SurfaceFlinger 着色器预热

[模块地图](../README.md) · [English](#english) · [子项目详细说明](../../misc/modules/sf-demand-shaders/README.md)

## 上游基准

Android SurfaceFlinger 支持在开机阶段预编译/预热着色器缓存，策略由系统属性 `service.sf.prime_shader_cache` 控制。

## 修改原因

开机预热会提前编译并常驻保存大量可能永远不会用到的着色器组合，增加 SurfaceFlinger 的内存占用。将编译推迟到首次实际使用时，可以用首次转场的编译开销换取更低的常驻内存（PSS）。

## 修改内容

- **按需编译模块**：提供面向匹配原版 SurfaceFlinger 的独立 KernelSU 模块，通过非持久属性设置 `service.sf.prime_shader_cache=false`。
- **安装约束与切换**：安装脚本校验设备型号、SDK 版本和 `/system/bin/surfaceflinger` 二进制 SHA-256；在 KernelSU 管理器中启用或禁用并**完整重启 Waydroid 容器**后，分别生效「按需编译」或「镜像默认预热策略」。

## 仍然存在的问题

- 首次使用尚未编译的着色器组合时，界面转场可能需等待编译。

## 后续改进方向

- 适配新版 SurfaceFlinger 构建时，先同时测量**冷缓存首次转场 P99**、**热态帧时**与 **PSS**，确认收益与代价后再更新模块兼容性校验。
- 可独立评估静态图层缓存：先核对实际提交缓冲的尺寸、裁剪矩形和归还时机，再比较重复合成所节省的 GPU 开销。

---

<a id="english"></a>

# Optional SurfaceFlinger shader priming policy

[Module map](../README.md#english) · [Detailed guide](../../misc/modules/sf-demand-shaders/README.md#english)

## Upstream baseline

Android SurfaceFlinger can prime its shader cache at boot according to `service.sf.prime_shader_cache`.

## Why change it?

Boot-time priming retains memory for shader combinations that may never be used. Deferring compilation until first draw trades initial transition latency for a lower resident footprint (PSS).

## What changed?

- **On-demand shader module**: An optional KernelSU module (separate from the runtime package) sets the nonpersistent property `service.sf.prime_shader_cache=false`.
- **Checks and toggling**: The installer checks device ID, SDK level and the `/system/bin/surfaceflinger` SHA-256. Toggling the module and performing a full **Waydroid container restart** switches between on-demand compilation and the image’s default policy.

## Remaining limitations

- A transition that uses a shader combination for the first time may have to wait for compilation.

## Next steps

- Measure cold-cache first-transition P99, warm frame time and PSS on any new SF build before adding it to the module’s allowlist.
- Evaluate static-layer caching separately: verify buffer dimensions, crop rectangles and retirement before comparing saved GPU composition work.
