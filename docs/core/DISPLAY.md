# 物理显示：Waydroid HWC 到嵌套 Weston

[模块地图](../README.md) · [English](#english)

## 上游基准

Waydroid 镜像的 vendor HWC 负责管理 Wayland 表面；嵌套 Weston 14.0.2（`015b3b4d`）在 `attach` 时默认调用 `weston_buffer_from_resource` 解析客户端提交的 `wl_buffer`。

## 修改原因

SurfaceFlinger 合成出的物理 `CLIENT` target 已经位于 GPU 显存上。如果仍经共享内存（`wl_shm`）传递整帧，就会引入额外的 GPU 读回和像素复制开销；同时，**纹理导入**、**GPU 最后一次读取完成**和**生产者允许覆写**发生在三个不同的时点，仅靠 Wayland 自身的缓冲协议无法表达。

## 修改内容

- **HWC 包装器与 Wayland 载体附着**：
  - `hwcomposer.waydroid.so` 保留了原版 vendor HAL 对 Wayland 表面、图层叠放顺序、损伤矩形（damage）和 `commit` 的管理逻辑。
  - 全屏 UI 按 HWC 层类型、句柄和缓冲区用途分组；无法确认整组时交给原版 HWC。状态栏、任务栏和分栏窗口的像素尺寸不参与图层身份判断。
  - 对符合布局条件的 `CLIENT` target，HWC 先通过 `prepare_target` 将 D3D12 共享纹理交给嵌套 Weston，并用 `reuse` 把导入后的纹理关联到原本的 `wl_buffer`（作为承载该次提交的 **carrier**）；随后照常在该表面上执行 `attach` 与 `commit`。
  - `prepare_target` 携带真实宽高。旧版不带尺寸的 `prepare_client` 仅保留协议编号，返回未接受，客户端可以继续使用原载体。
  - Weston 在 `attach` 入口通过自定义协议 `wd-texture-attach-v1` 的 `consume` 钩子接管，由 GL renderer 导入 opaque fd。
  - 已验证过的生产者与尺寸组合会启用异步 `prepare`；一旦导入被拒绝，则回退到有效的 CPU 镜像（`wl_shm`），必要时保留上一帧画面，避免黑屏或撕裂。
- **刷新率继承与 VSync 时序**：
  - 嵌套 Weston 的 Wayland 后端在启动时自动继承当前活跃父输出（WSLg）的刷新率。
  - **固定相位 HWC**（运行包默认相位模式 2，详见 [clock](../../src/android/hwc/phase.c)）：以单调时钟报告线程实际唤醒时间，并把客户端回调放到计时锁之外执行，避免冷启动时出现锁反转。

源码入口：[HWC wrapper](../../src/acc/adapter.c) · [protocol](../../src/weston/texture.xml) · [attach](../../src/weston/libweston/compositor.c) · [renderer](../../src/weston/libweston/renderer-gl/texture.c) · [retirement](../../src/weston/libweston/renderer-gl/texture-return.h) · [clock](../../src/android/hwc/phase.c)

<a id="fig-d1-zh"></a>

**图 D1：从 CLIENT target 到窗口与归还信号**

```mermaid
flowchart LR
  A["R06 · 物理 CLIENT target"] -->|"共享纹理"| B["prepare_target / reuse"]
  A -->|"导入失败"| C{"有有效镜像？"}
  C -->|"有"| D["wl_shm"]
  C -->|"恢复失败"| H["保留原画面"]
  B --> W["嵌套 Weston"]
  D --> W
  A -.->|"原表面 attach / commit"| W
  W -->|"WSLg"| P["R07 · Windows 窗口"]
  W -.->|"已退役且 GPU 读完"| R["R09 · 归还确认"]
```

**同号接读：** [R06 · 从 SF 合成接入](SYSTEM-RENDERING.md#fig-s1-zh) · [R07 · 窗口呈现总览](../README.md#fig-m2-zh) · [R09 · 生产者收到确认后](../README.md#fig-m3-zh)

### 刷新率验证

在 1920×1080、父输出 120 Hz 且已启用刷新率继承的条件下滚动「设置」列表，63 个相邻图层就绪间隔的中位数为 8.38 ms，P95 为 10.22 ms。测点位于 SurfaceFlinger，描述的是 Android 图层提交节奏。

## 仍然存在的问题

- `wl_buffer.release` 只代表 Wayland 缓冲区本身已可释放；如果要安全覆写独立的 GPU 纹理资源，还必须满足最后一次 GPU 读取已完成的同步条件。
- 嵌套后端仅在启动时获取一次所选父输出的刷新率。

## 后续改进方向

- 在混合刷新率多显示器间拖动窗口时，重新协商显示模式；并用同一帧标识对齐 HWC 交帧、Weston GPU 完成与 Windows 物理呈现，再评估延迟归还或全屏直通（direct presentation）。
- 评估全屏直通时，需先核对侧层、透明度、颜色空间和归还信号是否正确保留，再比较省下的合成或复制开销。
- 对于上传堆策略，可参考 [Ika 的 WSL Mesa 补丁](https://github.com/DesktopECHO/ika/tree/197db5dbfaed8c1f4ebc6cfe83348ec004065601/src/tools/mesa)，在目标显卡适配器上分别测量 Gallium 与 DZN 从 CPU 写入到 GPU 首次使用的总耗时。

---

<a id="english"></a>

# Physical display: Waydroid HWC to nested Weston

[Module map](../README.md#english)

## Upstream baseline

The image’s vendor HWC owns Wayland surfaces. Nested Weston 14.0.2 (`015b3b4d`) resolves an attached `wl_buffer` via `weston_buffer_from_resource`.

## Why change it?

The physical `CLIENT` target already resides on the GPU. Transferring the full frame through shared memory (`wl_shm`) adds readback and copy overhead. In addition, **texture import**, **final GPU read completion** and **permission to overwrite** happen at three distinct points that `wl_buffer` semantics alone cannot distinguish.

## What changed?

- **HWC wrapper and carrier attachment**:
  - `hwcomposer.waydroid.so` preserves the vendor HAL’s surface management, layer stacking, damage tracking and commit flow.
  - In full UI mode the wrapper groups layers by HWC type, buffer handle and usage. Uncertain stacks stay with the vendor HWC; panel and split-window dimensions are not layer identities.
  - For eligible `CLIENT` targets, HWC calls `prepare_target` to send the D3D12 texture to nested Weston, binds the imported result to the original `wl_buffer` (the **carrier**) via `reuse`, and commits on the original surface as usual.
  - `prepare_target` carries the actual dimensions. The dimensionless `prepare_client` opcode remains reserved and returns a negative acknowledgement, leaving the original carrier available.
  - Weston’s attach hook invokes `wd-texture-attach-v1`’s `consume` handler, and the GL renderer imports the opaque FD.
  - Proven producer/size pairs qualify for asynchronous `prepare`. If import is rejected, presentation falls back to a valid CPU mirror (`wl_shm`) or keeps the previous surface contents.
- **Refresh inheritance and VSync timing**:
  - The nested Wayland backend inherits the active parent WSLg output’s refresh rate at startup.
  - **Fixed-phase HWC** (packaged phase mode 2; see [clock](../../src/android/hwc/phase.c)): reports actual monotonic wakeups and executes client callbacks outside its timing mutex to prevent cold-start lock inversion.

Source entry points: [HWC wrapper](../../src/acc/adapter.c) · [protocol](../../src/weston/texture.xml) · [attach](../../src/weston/libweston/compositor.c) · [renderer](../../src/weston/libweston/renderer-gl/texture.c) · [retirement](../../src/weston/libweston/renderer-gl/texture-return.h) · [clock](../../src/android/hwc/phase.c)

<a id="fig-d1-en"></a>

**Figure D1: From CLIENT target to window and return signal**

```mermaid
flowchart LR
  A["R06 · Physical CLIENT target"] -->|"Shared texture"| B["prepare_target / reuse"]
  A -->|"Import rejected"| C{"Valid mirror?"}
  C -->|"Yes"| D["wl_shm"]
  C -->|"Recovery failed"| H["Keep previous content"]
  B --> W["Nested Weston"]
  D --> W
  A -.->|"attach / commit"| W
  W -->|"WSLg"| P["R07 · Windows window"]
  W -.->|"Retired; GPU done"| R["R09 · Return ACK"]
```

**Follow the same ID:** [R06 · from SF composition](SYSTEM-RENDERING.md#fig-s1-en) · [R07 · window presentation overview](../README.md#fig-m2-en) · [R09 · what the producer does with the ACK](../README.md#fig-m3-en)

### Refresh-rate validation

With refresh inheritance enabled, scrolling Settings at 1920×1080 on a 120 Hz parent output produced a median layer-ready interval of 8.38 ms and a P95 of 10.22 ms across 63 intervals. The measurement is taken at SurfaceFlinger and describes Android layer submission timing.

## Remaining limitations

- `wl_buffer.release` releases the Wayland buffer itself; overwriting an independent GPU resource still requires last-reader GPU completion.
- The nested backend samples the parent output’s refresh rate once at startup.

## Next steps

- Renegotiate modes when moving windows across mixed-refresh outputs, and correlate HWC, Weston GPU completion and Windows presentation for the same frame before evaluating deferred release or fullscreen direct presentation.
- When evaluating fullscreen direct presentation, verify that side layers, alpha, color space and release signaling remain intact before comparing saved composition/copy work.
- For upload heap policies, compare the [Ika WSL Mesa patches](https://github.com/DesktopECHO/ika/tree/197db5dbfaed8c1f4ebc6cfe83348ec004065601/src/tools/mesa) on the target adapter, timing CPU writes through first GPU use separately for Gallium and DZN.
