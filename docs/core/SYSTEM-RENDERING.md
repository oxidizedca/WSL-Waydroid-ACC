# SurfaceFlinger、HWUI 与系统帧时

[模块地图](../README.md) · [English](#english)

> [!NOTE]
> 平台 SF、配套光标 libgui、私有 HWUI 与角色 HAL 均随运行包交付；[源码、加载位置和独立平台构建](RELEASE.md)。

## 上游基准

平台补丁对照 WayDroid-ATV `frameworks/native@8d37c25e`；HWUI 录制器补丁对照 `external/skia@22f5edb6`。`skiavkthreaded` 与 `skiaglthreaded` 两种 RenderEngine 后端均沿用 Ganesh。

## 修改原因

系统合成器必须精确读取本次 `acquire` 对应的像素代次，并在 GPU 读取结束后才归还；另一方面，当一个渲染通道的全尺寸 `CLEAR` 必然覆写整块旧内容时，提前把旧像素上传到 GPU 只会徒增等待延迟。

## 修改内容

<a id="ui-wide"></a>

- **按代次交接（SurfaceFlinger 平台补丁）**：
  - `LayerFE`、快照与 `Output` 把本次取得的缓冲区身份信息一路传递到 RenderEngine（修复工作线程按值拷贝丢失来源信息的问题）。
  - 若提供匹配本代的读者凭据，RenderEngine 使用不可变纹理视图并保留其 `acquire fence`；否则回退使用原缓冲。每次提交独立持有读者，待完成 fence 就绪或发生错误后再归还。

<a id="shade-full-clear"></a>
<a id="shade-recorder"></a>

- **省去确定无用的旧图上传（Skia 录制器 + HAL）**：
  - SystemUI 的 Ganesh 录制器仅在「单层、单 mip、单采样、单颜色附件的全尺寸 `CLEAR/STORE`」且绘制前只剩该图像一条屏障时给出证明。
  - HAL 独立核对这是已注册的可映射外部 AHB 颜色目标及屏障条件后，跳过旧图上传；局部 `CLEAR`、`LOAD` 及布局不确定的附件仍走常规路径，所有提交依赖和必要写回保持不变。

<a id="sf-wait-clock"></a>
<a id="hwc-staging"></a>

- **缩短提交等待与光标兼容性**：
  - SystemUI 与 Launcher 使用**批次 fence**；SystemUI 另外保留最多 **64 MiB** 已归还的暂存空间，并通过独立入口加载配套的私有 `libhwui`。
  - SurfaceFlinger 支持 `skiavkthreaded` 与 `skiaglthreaded`；即便 SF 使用 Vulkan 合成，应用侧仍可继续提交 GLES 画面。
  - 针对镜像中 Vulkan RenderEngine 无法稳定采样 BGRA 光标的问题，通过修补 `libgui` 让系统选择普通 RGBA 光标分配，使其也能作为 `CLIENT` 图层被正确采样。

源码入口：[SF 代次交接](../../src/android/surfaceflinger/frameworks-native.patch) · [Skia 录制器](../../src/android/ui/skia-full-clear.patch) · [角色分流](../../src/mesa/dzn/hal/system-router.c) · [光标兼容](../../misc/cursor-rgba/README.md)

<a id="fig-s1-zh"></a>

**图 S1：合成输出与输入纹理归还**

```mermaid
flowchart LR
  A["R05 · SF 取得图层"] --> B{"本代读者凭据匹配？"}
  B -->|"是"| C["不可变纹理视图<br/>保留 acquire fence"]
  B -->|"否"| D["使用原缓冲"]
  C --> E["RenderEngine<br/>提交合成"]
  D --> E
  E --> F["R06 · 物理 CLIENT target"]
  E -.->|"完成 fence 或错误"| G["归还该次提交持有的读者"]
```

**同号接读：** [R05 · 按槽与代次取得图层](FRAME-BROKER.md#fig-b1-zh) · [R05 · Vulkan 图层的来源](VULKAN.md#fig-v1-zh) · [R06 · 继续看 HWC](DISPLAY.md#fig-d1-zh)

### AHardwareBuffer 的读写路径与上传池

- **应用侧**：根据当前是否启用 Vulkan 合成器、像素格式和 `usage` 选择可写颜色目标。
- **SurfaceFlinger 侧**：对只读且不作颜色附件的输入只准备上传；归还时保留同步语义，省去下载缓冲与回读命令。
- **128 MiB 分片上传池**：不超过 **8 MiB** 的上传请求可从最多 **4 块、每块 32 MiB** 的块中按 **64 KiB** 对齐切出分片，分片随图像生命周期存活；空间不足或大图改用独立分配。该 **128 MiB** 上传池与 SystemUI 的 **64 MiB** 暂存池分开计量。

<a id="ui-low-120"></a>

### 系统界面的帧时（120 Hz Vulkan 合成）

在 **1920×1080、120 Hz、Vulkan 合成**下，每个场景分 **4 组**、共执行 **16 次**计分手势，按 SurfaceFlinger `FrameTimeline` 的整屏显示帧间隔合并计算：

| 场景 | 有效间隔数 | 合并 1% low | 各组 1% low 范围 |
|---|---:|---:|---:|
| 桌面应用抽屉 | 1127 | **90.56 FPS** | 86.11–97.70 FPS |
| 下拉通知栏 | 1125 | **95.56 FPS** | 91.28–100.58 FPS |

> [!NOTE]
> **90 FPS** 是合并样本的验收目标（抽屉场景仍有单组低于该目标）。表中数据来自 120 Hz 父输出下的 Android 合成帧间隔；最近任务、60 Hz 输出和 Windows 物理呈现分别计时。

## 仍然存在的问题

- 独立纹理视图的通用准入前提是生产者能交付可信的内容代次与读者生命周期；最近任务（Recents）还涉及缩略图创建与销毁的同步边界。
- 普通 BGRA、RGB565、FP16 和 RGB10A2 仍需分别检查分配与采样支持。
- 关闭锁屏时，Quickstep 在首次导航栏位置回调前可能错误裁剪「设置」的 splash 画面；启用滑动锁屏，或展开再收起通知栏，可绕过该镜像问题。

## 后续改进方向

- 先用**同槽换代**、**取消提交**和**迟到的完成 fence** 验证更多生产者，再扩大按需写回（lazy writeback）的适用范围。
- 优化最近任务时，分别计量缩略图准备、应用图层交付与 SurfaceFlinger 的显示帧间隔，定位主要瓶颈。

---

<a id="english"></a>

# SurfaceFlinger, HWUI and system frame pacing

[Module map](../README.md#english)

> [!NOTE]
> The package ships SF, the matching cursor libgui, private HWUI and role HALs. See [source, destinations and separate platform rebuild](RELEASE.md#english).

## Upstream baseline

Platform patches target WayDroid-ATV `frameworks/native@8d37c25e`; the HWUI recorder targets `external/skia@22f5edb6`. Both `skiavkthreaded` and `skiaglthreaded` RenderEngine backends use Ganesh.

## Why change it?

The compositor must read the exact acquired generation and release it only after GPU reads finish. Conversely, when a full-surface `CLEAR` is guaranteed to overwrite all old pixels, uploading those stale pixels first adds unnecessary wait latency.

## What changed?

- **Generation handoff (platform SF patches)**:
  - `LayerFE`, snapshots and `Output` carry acquisition identity across worker thread copies into RenderEngine.
  - A matching reader capability selects an immutable texture view while preserving its `acquire fence`; otherwise the original buffer is used. Each submission retains its own reader until completion or error.
- **Eliding proven dead uploads (Skia recorder + HAL)**:
  - SystemUI’s Ganesh recorder certifies a full-extent `CLEAR/STORE` on a single-layer, single-mip, single-sample color attachment when only one pending image barrier remains.
  - The HAL verifies the external writable AHB and barrier conditions before skipping the upload. Partial clears, `LOAD` and ambiguous layouts follow the regular path; submission dependencies and required writebacks stay intact.
- **Submission waits and cursor compatibility**:
  - SystemUI and Launcher use **batch fences**; SystemUI retains up to **64 MiB** of retired staging and loads its paired private `libhwui`.
  - SF supports both `skiavkthreaded` and `skiaglthreaded`; GLES apps continue to compose under Vulkan SF.
  - The image-specific `libgui` cursor setting opts out to ordinary RGBA so the cursor can also be sampled reliably in `CLIENT` composition.

Sources: [SF handoff](../../src/android/surfaceflinger/frameworks-native.patch) · [Skia recorder](../../src/android/ui/skia-full-clear.patch) · [role router](../../src/mesa/dzn/hal/system-router.c) · [cursor compatibility](../../misc/cursor-rgba/README.md#english)

<a id="fig-s1-en"></a>

**Figure S1: Composition output and input texture return**

```mermaid
flowchart LR
  A["R05 · SF acquires layer"] --> B{"Matching reader<br/>capability?"}
  B -->|"Yes"| C["Immutable texture view<br/>with acquire fence"]
  B -->|"No"| D["Use original buffer"]
  C --> E["RenderEngine<br/>submits composition"]
  D --> E
  E --> F["R06 · Physical CLIENT target"]
  E -.->|"Fence / error"| G["Release reader for<br/>this submission"]
```

**Follow the same ID:** [R05 · acquisition by slot and generation](FRAME-BROKER.md#fig-b1-en) · [R05 · Vulkan layer source](VULKAN.md#fig-v1-en) · [R06 · continue to HWC](DISPLAY.md#fig-d1-en)

### AHardwareBuffer reads, writes and upload arena

- **App side**: Writable color targets are selected based on Vulkan compositor status, pixel format and `usage`.
- **SF side**: Read-only SF inputs that are not color attachments prepare uploads only; release preserves synchronization and skips the download buffer and readback command.
- **128 MiB sliced arena**: Uploads up to **8 MiB** can lease **64 KiB**-aligned slices for the image lifetime from at most **four 32 MiB chunks**; larger or non-contiguous requests fall back to standalone allocations. This 128 MiB arena is separate from SystemUI’s 64 MiB staging pool.

### System UI frame pacing (120 Hz Vulkan composition)

At **1920×1080, 120 Hz** with Vulkan composition, **16 scored gestures** across **4 groups** per scene yielded the following pooled SurfaceFlinger `FrameTimeline` display intervals:

| Scene | Valid intervals | Pooled 1% low | Group 1% low range |
|---|---:|---:|---:|
| Launcher app drawer | 1127 | **90.56 FPS** | 86.11–97.70 FPS |
| Notification shade | 1125 | **95.56 FPS** | 91.28–100.58 FPS |

> [!NOTE]
> The **90 FPS** target applies to the pooled metric; individual drawer groups can still dip below it. The table uses Android composition intervals with a 120 Hz parent output. Recents, 60 Hz output and Windows presentation are measured separately.

## Remaining limitations

- General use of immutable views requires producers that supply trusted generations and reader lifetimes; Recents also creates and destroys snapshots.
- Ordinary BGRA, RGB565, FP16 and RGB10A2 require separate allocation and sampling checks.
- With the lock screen disabled, Quickstep can crop the Settings splash before the first navigation-bar position callback; swipe-to-unlock or toggling the shade works around this image behavior.

## Next steps

- Validate more producers under slot reuse, cancellation and delayed completion fences before extending lazy writeback.
- For Recents, measure snapshot preparation, app-layer delivery and SF display-frame intervals separately.
