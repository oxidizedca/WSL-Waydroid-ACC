# 应用帧、gralloc 与共享纹理 broker

[模块地图](../README.md) · [English](#english)

## 上游基准

Android 16 由 gralloc 和 mapper 管理图形缓冲分配，由 BufferQueue 负责槽位分配、排队交付与释放归还。

## 修改原因

WSL 侧的 D3D12 共享纹理与 Android 可内存映射的 gralloc 像素平面（plane）采用完全不同的句柄和同步语义；此外，同一个 BufferQueue 槽位在连续多帧间也会反复装入不同代次（generation）的新内容。

## 修改内容

整套共享与延迟写回协议按三步运转：

1. **生产者校验与等待**：生产者从 BufferQueue dequeue 出槽位，等待其 acquire fence，并校验格式、行跨度（stride）、usage 标志及底层分配身份。
   - RGBA8 应用图层每轴可为 16–8192 像素，物理显示目标每轴可为 1–8192 像素。stride 以像素为单位，可以大于宽度；包含行尾填充的整块平面必须能用正的 32 位有符号字节数表示，且实际分配必须足够大。
2. **向 `input-broker` 发布代次**：对满足条件的帧，通过 Unix 套接字向宿主进程 `input-broker` 提交 gralloc plane、共享纹理 fd 和完成 fd。broker 校验发送者身份，将底层分配与新的**内容代次**绑定；生产者收到对应序号的 ACK 后才正式将原槽位 queue 给消费者。
3. **合成端按代次取图与按需镜像**：合成端根据分配身份和内容代次导入 GPU 纹理。
   - 若平面允许 CPU 写入，必须重新校验内容有效性——计算 **BLAKE3 摘要**时覆盖每一行的行尾填充字节（row padding）。
   - 当下游确实需要 CPU 像素（或 GPU 纹理导入失败）时，由宿主的 `texture-consumer` 负责生成对应代次的 CPU 镜像。

源码入口：[producer](../../src/acc/window.h) · [broker](../../src/host/broker.c) · [import](../../src/acc/input.h) · [CPU mirror](../../src/host/consumer.c) · [digest](../../src/host/mirror-digest.h)

<a id="fig-b1-zh"></a>

**图 B1：按槽位发布，按代次取图**

```mermaid
flowchart LR
  A["取得窗口槽<br/>并等待 fence"] -->|"可共享"| B["R03 · 发布共享图层"]
  B -.->|"broker ACK"| C["R04 · 排队原窗口槽"]
  A -->|"不满足共享条件"| P["写入兼容平面"] --> C
  C --> D["R05 · SF 取得图层"]
  D -->|"匹配分配与代次"| E["采样 GPU 纹理"]
  D -->|"需要 CPU 像素"| F["读取有效平面<br/>按需生成镜像"]
```

**同号接读：** [R03 · GLES 的纹理来自哪里](GLES-MESA.md#fig-g1-zh) · [R04 · 对照 Vulkan 窗口入队](VULKAN.md#fig-v1-zh) · [R05 · 继续看合成](SYSTEM-RENDERING.md#fig-s1-zh)

### 特殊复用路径

- **静态壁纸同代重绑**：对紧密布局、分配身份匹配且实际 DMA-BUF 长度与整图字节数完全一致的 RGBA8 壁纸，在 DMA-BUF CPU 读同步区间内逐字节比对，确认内容完全一致时才重绑同一代次。
- **首帧恢复**：在 Launcher 窗口宽高与 Android 当前报告的显示尺寸一致时，对首个有效帧之前的普通发布识别 RGBA 四通道全零（透明黑）。满足默认读帧缓冲与紧密打包等条件时，broker 的 GPU 查询可省去确认用的 CPU 读回；有有效备份时才恢复。
- **短命窗口借用暂存槽**：生命期短暂的窗口可借回已完成写入的同规格 CPU 暂存槽。

## 仍然存在的问题

- 应用输入图层与最终物理显示目标分别独立判断能否走共享路径。
- CPU 写入、缩略图抓取和局部更新等场景仍可能要求保留旧像素内容；共享与 CPU 镜像拒绝受保护输入；退回原处理或失败，未验证端到端 DRM 播放。

## 后续改进方向

在进一步扩大延迟写回适用范围时，先补充覆盖**同槽换代**、**迟到的读者**、**导入被拒**与**提前销毁**四类边界用例；先逐像素核对每一代次的内容一致性，再比较从发布到取回的端到端延迟。

---

<a id="english"></a>

# Application buffers and the texture broker

[Module map](../README.md#english)

## Upstream baseline

Android 16 gralloc and mapper manage buffer allocations; BufferQueue manages slot acquisition, queueing and release.

## Why change it?

A WSL D3D12 texture and an Android-mappable pixel plane use distinct handle types and synchronization rules, and a single BufferQueue slot carries successive content generations across frames.

## What changed?

The sharing and lazy-mirror protocol runs in three stages:

1. **Producer validation**: Dequeue a slot, wait for its acquire fence, and validate format, stride, usage flags and allocation identity.
   - RGBA8 app layers support 16–8192 pixels per axis; physical targets support 1–8192. Stride is in pixels and may exceed width. The padded plane must fit a positive signed 32-bit byte count and the actual backing allocation.
2. **Generation publication via `input-broker`**: For eligible frames, send the plane, texture and completion FDs to `input-broker` over a Unix socket. The broker verifies the sender and binds the allocation to a content generation; the producer queues the Android slot only after receiving the matching ACK.
3. **Generation-matched import and on-demand mirroring**: The compositor imports the GPU texture by allocation identity and generation.
   - CPU-writable planes are revalidated with a **BLAKE3 digest** that covers row padding.
   - When a CPU reader requires pixels—or GPU import fails—`texture-consumer` materializes the matching CPU mirror.

Source entry points: [producer](../../src/acc/window.h) · [broker](../../src/host/broker.c) · [import](../../src/acc/input.h) · [CPU mirror](../../src/host/consumer.c) · [digest](../../src/host/mirror-digest.h)

<a id="fig-b1-en"></a>

**Figure B1: Publish by slot, acquire by generation**

```mermaid
flowchart LR
  A["Dequeue slot;<br/>wait on fence"] -->|"Shareable"| B["R03 · Publish shared layer"]
  B -.->|"broker ACK"| C["R04 · Queue original slot"]
  A -->|"Ineligible"| P["Populate pixel plane"] --> C
  C --> D["R05 · SF acquires layer"]
  D -->|"Generation match"| E["Sample GPU texture"]
  D -->|"CPU read"| F["Read valid plane;<br/>mirror if needed"]
```

**Follow the same ID:** [R03 · GLES texture source](GLES-MESA.md#fig-g1-en) · [R04 · Vulkan queue path](VULKAN.md#fig-v1-en) · [R05 · continue to composition](SYSTEM-RENDERING.md#fig-s1-en)

### Special reuse cases

- **Wallpaper rebinding**: Tightly packed RGBA8 wallpapers with matching identity and exact DMA-BUF length may rebind the same generation only after byte-for-byte comparison inside the CPU read synchronization bracket.
- **First-frame recovery**: Only on ordinary Launcher publications whose buffer matches the current Android display dimensions, before the first valid frame. All four channels must be zero, including alpha. Under the default read-framebuffer and tight-pack guards a broker GPU query replaces the confirmation readback; recovery needs a valid backup.
- **Staging-slot borrowing for short-lived windows**: A short-lived window can borrow a matching CPU staging slot once its prior write finishes.

## Remaining limitations

- Application inputs and physical display output qualify independently for texture sharing.
- CPU writes, snapshots and partial updates can still require preserved contents; the shared/mirror fast paths reject protected inputs and defer to the original path or fail; end-to-end DRM is unverified.

## Next steps

Before extending lazy writeback, exercise slot reuse, late readers, rejected imports and early destruction, and verify per-generation pixels prior to comparing publish-to-fetch latency.
