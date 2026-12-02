# 开发者地图：从上游源码读本项目

[项目首页](../README.md) · [English](#english)

[核心模块](core/)按一帧从 Android 到 Windows 的路径组织；[配套功能](misc/)介绍输入、调试、ARM64 兼容和系统工具。源码入口在各模块文档中，安装与构建入口见[仓库布局](../README.md#仓库布局)。

- **上游基准 / 修改原因 / 修改内容**：说明改动发生在哪个接口、资源由谁持有、何时可以安全归还。
- **仍然存在的问题 / 后续改进方向**：标出已确认的限制和待验证的优化方向。
- [运行包、进程分流与安装前置条件](core/RELEASE.md) · [从原版镜像首次安装](../README.md#3-部署流程)。

## 阅读图例

以需要 SurfaceFlinger（SF）合成的一帧为例，整条链路分为三段：

1. **渲染与合成**（[图 M1](#fig-m1-zh)）：应用绘制 → 输出 **R06 · 物理 CLIENT target**（SurfaceFlinger 执行 GPU 合成后交由 HWC 显示的目标帧）。
2. **呈现与退役分支**（[图 M2](#fig-m2-zh)）：从 **R06** 分出两条并行结果——画面经由 **R07 · Windows 窗口**呈现，纹理租约则在 **R08 · Weston 纹理退役**后准备归还。
3. **归还与槽位复用**（[图 M3](#fig-m3-zh)）：从 **R08** 发出 **R09 · 归还确认**，决定后续帧能否复用原纹理分配。

图中的连线与编号约定如下：

- **实线**：绘制调用或图像像素内容；**虚线**：BufferQueue 槽位、句柄或同步信号。
- **同号接读**：同一交接点在所有模块图中使用相同编号和名称——`R` 表示渲染与显示，`IN` 表示输入，`ADB` 表示调试连接。

<a id="fig-m1-zh"></a>

### 1. 应用绘制 → R06 · 物理 CLIENT target

```mermaid
flowchart LR
  App["Android 应用"] --> GL["R01 · GLES 绘制"]
  App --> VK["R02 · 取得交换链图像"]
  GL -->|"Gallium"| GPU["Windows GPU<br/>绘制图层"]
  VK -->|"Dozen"| GPU
  GPU --> Tex["共享纹理"]
  GPU -->|"按需写回"| Plane["gralloc 像素平面"]
  Tex -->|"采样"| SF["R05 · SF 取得图层"]
  Tex -.->|"broker"| Broker["R03 · 发布共享图层"]
  Broker -.->|"代次、同步"| SF
  Plane --> SF
  App -.-> BQ["BufferQueue"]
  BQ -.->|"槽位、fence"| SF
  SF -->|"GPU 合成"| Target["R06 · 物理 CLIENT target"]
```

**同号接读：** [R01 · GLES 分支](core/GLES-MESA.md#fig-g1-zh) · [R02 · Vulkan 分支](core/VULKAN.md#fig-v1-zh) · [R03 · broker 发布](core/FRAME-BROKER.md#fig-b1-zh) · [R05 · SF 合成](core/SYSTEM-RENDERING.md#fig-s1-zh) · [R06 · 接着看显示](#fig-m2-zh)

GLES 和 Vulkan 分别经由 Mesa Gallium 与 Dozen（DZN），通过 D3D12 / `/dev/dxg` 在 Windows GPU 上绘制。应用仍然按照 Android 原生方式向 BufferQueue 排队槽位；在共享纹理路径上，`input-broker` 负责把该次 acquire 对应的内容代次（generation）和 GPU 纹理关联起来。

<a id="fig-m2-zh"></a>

### 2. R06 · 物理 CLIENT target → R07 · Windows 窗口（呈现）或 R08 · Weston 纹理退役（归还）

```mermaid
flowchart LR
  Target["R06 · 物理 CLIENT target"] -->|"可共享"| Tex["D3D12 纹理"]
  Target -->|"兼容路径"| Shm["CPU 镜像 / wl_shm"]
  Target -.-> HWC["Waydroid HWC"]
  HWC -.->|"提交表面"| Weston["嵌套 Weston"]
  Tex -->|"导入、采样"| Weston
  Shm --> Weston
  Weston --> Parent["父级 WSLg"] --> Win["R07 · Windows 窗口"]
  Weston -.-> Lease["R08 · Weston 纹理退役"]
```

**同号接读：** [R06 · 目标从哪里来](#fig-m1-zh) · [R06 · HWC 如何交帧](core/DISPLAY.md#fig-d1-zh) · [R08 · 退役后怎样复用](#fig-m3-zh)

应用图层与最终物理显示目标分别独立判断能否走共享纹理路径。对合格的显示目标，HWC 通过 `prepare_target` / `reuse` 把 D3D12 纹理关联到原 Wayland 缓冲（carrier），并继续在原 Wayland 表面上提交。窗口呈现与纹理归还是从嵌套 Weston 分出的两条独立路径——读取完成信号由 Weston 发给生产者。

<a id="fig-m3-zh"></a>

### 3. R08 · Weston 纹理退役 → R09 · 归还确认 → 后续帧的 R06 · 物理 CLIENT target

```mermaid
flowchart LR
  Retired["R08 · Weston 纹理退役"] -.->|"GPU 最后一次读取完成"| Ack["R09 · 归还确认"]
  Ack -.-> Check{"生产者再用该槽：<br/>身份、规格和确认均匹配？"}
  Check -->|"是：复用原纹理"| Write["写入后续帧的<br/>合成结果"]
  Check -->|"否：另取新纹理"| Write
  Write --> Publish["发布新代次"] -->|"交给 HWC"| Next["R06 · 物理 CLIENT target"]
```

**同号接读：** [R08 · 从哪条呈现分支退役](#fig-m2-zh) · [R09 · 谁发出归还确认](core/DISPLAY.md#fig-d1-zh) · [R06 · 下一帧再次呈现](#fig-m2-zh)

上图以 Vulkan `CLIENT` target 为例说明纹理复用边界：

- 生产者复用**纹理内存分配**，并写入新一帧的像素。
- 生产者再次访问同一槽位时，必须核对**分配身份、宽高与行跨度**，并以**非阻塞方式**读取旧代次的归还确认。
- 缺少有效确认时，生产者另取纹理。`wl_buffer.release` 释放 Wayland 缓冲；复用纹理还要等 GPU 最后一次读取完成。

相关实现见 [Weston 归还信号](../src/weston/libweston/renderer-gl/texture-return.h) 与 [Vulkan 生产者的取回和发布](../src/mesa/dzn/roles/sf/physical.inc)；模块细节见[应用帧与 broker](core/FRAME-BROKER.md)、[系统合成](core/SYSTEM-RENDERING.md)和[物理显示](core/DISPLAY.md)。

**测量口径：** 应用交帧、SurfaceFlinger 合成和 Windows 窗口呈现是三个时间点。比较帧时请选用同一时间点和工作负载。

---

## 核心内容 (`core/`)

| 模块 | 核心问题 | 说明 |
|---|---|---|
| [Android 进程内的 glibc 加载器](core/ELF-BRIDGE.md) | Linux 驱动如何跑在 Bionic 进程中？ | ELF 映射、TLS 隔离、ABI 适配器与只读页跨进程共享 |
| [EGL/GLES 转接与 Gallium D3D12](core/GLES-MESA.md) | GLES 如何导出可共享的 D3D12 纹理？ | `_angle` 转接入口、pbuffer 导出 blit 与 Gallium 纹理/缓冲池 |
| [应用帧、gralloc 与共享纹理 broker](core/FRAME-BROKER.md) | 共享 GPU 纹理时为何仍需要槽位与代次？ | `input-broker` 代次绑定、`texture-consumer` 按需镜像与 BLAKE3 校验 |
| [物理显示：Waydroid HWC 到嵌套 Weston](core/DISPLAY.md) | 谁读完合成结果、由谁通知可归还？ | HWC 包装器、`wd-texture-attach-v1` 挂载、刷新率继承与归还确认 |
| [Android Vulkan HAL 与 Mesa Dozen](core/VULKAN.md) | Android Vulkan、ASTC 与 D3D12 如何衔接？ | DZN ICD 补丁、WSI 呈现、14 种 ASTC 块解码与独立构建命令 |
| [SurfaceFlinger、HWUI 与系统帧时](core/SYSTEM-RENDERING.md) | 系统 UI 如何合成？90 FPS 指什么？ | 代次交接、全屏 CLEAR 上传消除、批次 fence 与 120 Hz 帧时 |
| [视频平面与位图互操作](core/VIDEO-BITMAP.md) | 解码成功为何仍可能黑屏或丢图？ | Codec2 `YUV_420` 策略、YV12 转 RGBA 与 HWUI 位图写回 |
| [发行文件与进程分流](core/RELEASE.md) | 同一套产物由哪些进程加载？ | 从构建输入到安装路径、HAL 选择与平台组件 |
| [宿主运行时、构建与离线部署](core/HOST-RUNTIME.md) | 宿主服务、源码构建与离线包如何配合？ | `build.sh`、`deploy.sh`、systemd 服务分工与异步边界 |

## 杂项优化 (`misc/`)

| 模块 | 核心问题 | 说明 |
|---|---|---|
| [Weston 窗口、坐标与触摸输入](misc/WINDOW-INPUT.md) | 窗口缩放时如何保持触摸坐标正确？ | `-w fix`/`ratio`、`-m touch` 双指缩放与 uinput 虚拟触屏 |
| [可选系统模块：SurfaceFlinger 着色器预热](misc/SF-PREWARM.md) | 用启动预热换内存的代价是什么？ | 通过 KernelSU 模块关闭启动预编译以降低常驻 PSS |
| [Windows 到 Waydroid 的 ADB 转发](misc/ADB.md) | Windows 如何稳定连上会变的容器 IP？ | `127.0.0.1:15555` 临时回环代理与 `NoDelay=yes` |
| [Android 无损截图](misc/SCREENCAP.md) | 如何加速 PNG 输出而不改变像素？ | 任意分辨率 sRGB 快速路径、libdeflate 编码与分块写回 |
| [Digitalis：ARM64 应用转译](misc/DIGITALIS.md) | ARM64 游戏如何运行？CC1/短叶改了什么？ | 标志消除与同页短函数内联，及独立 overlay 部署 |
| [镜像的 GPU 开机误报](misc/GPU-BOOT-WARNING.md) | GPU 加速正常时为何仍报软件渲染告警？ | 针对 LineageOS 23.2 `services.jar` 判定分支的修正 |
| [KernelSU：WSL 内核与容器部署](misc/KERNELSU.md) | 为何模块编给 WSL 内核而非 boot.img？ | WSL2 `kernelsu.ko`、`ksud` 容器 cgroup 适配与验证 |

---

## 如何复查“相对上游”的差异

请以[版本与文件对照表](../README.md#当前版本使用的上游源码)为准。复查本地修改前，建议先分清仓库中三种文件的来源：

1. **Mesa / Weston 同路径覆盖**：与干净的 [Mesa 26.0.8 发布包](https://archive.mesa3d.org/mesa-26.0.8.tar.xz) 或 [Weston 14.0.2 提交](https://gitlab.freedesktop.org/wayland/weston/-/commit/015b3b4d4c05da44a22349ea6e651d1a8f678c59) 逐路径对比。
   构建使用的 `vendor/` 归档包含集成钩子，例如 Weston `compositor.c` 中的 attach 钩子。用上游发布版本作对照可以看到这些改动。
2. **Android 平台补丁**：SurfaceFlinger 对照 WayDroid-ATV `frameworks/native@8d37c25e`；HWUI 录制器对照 `external/skia@22f5edb6`。NDK 兼容头按单文件核对；vendor HAL、`libgui` 与 JAR 则需对照目标镜像原件的二进制哈希。
3. **独立分支**：DZN ICD 在干净 Mesa **26.3.0** 上应用指定补丁（Android HAL 为另建目录）；Digitalis 在 Android 16 分支 **8a2c30cb** 上顺序应用四份 Lite 补丁。两者各自按对应的固定版本比对。

在仓库根目录执行下列只读对比命令（将 `/path/to/mesa-26.0.8` 和 `/path/to/weston-14.0.2` 替换为对应的**干净上游源码目录**；`diff` 返回 `1` 表示存在预期差异）：

```bash
diff -u "/path/to/mesa-26.0.8/src/mesa/state_tracker/st_cb_readpixels.c" src/mesa/src/mesa/state_tracker/st_cb_readpixels.c
diff -u "/path/to/weston-14.0.2/libweston/compositor.c" src/weston/libweston/compositor.c
```

---

<a id="english"></a>

# Developer map: read the project against upstream

[Project home](../README.en.md).

The [core modules](core/) follow a frame from Android to Windows; the [companion guides](misc/) cover input, debugging, ARM64 compatibility and system tools. Each guide links to its implementation. See the [repository layout](../README.en.md#repository-layout) for build and install entry points.
- **Upstream baseline / Why change it? / What changed?**: identifies which interface changed, who owns the resource, and when it can safely be released.
- **Remaining limitations / Next steps**: documents verified boundaries and candidate follow-up optimizations.
- [Release contents, role routing and upgrade prerequisites](core/RELEASE.md#english) · [First install from stock images](../README.en.md#3-deployment).

## Diagram conventions

Following a frame composed by SurfaceFlinger (SF) splits into three stages:

1. **Render & compose** ([Figure M1](#fig-m1-en)): application rendering produces **R06 · Physical CLIENT target**.
2. **Present & retire** ([Figure M2](#fig-m2-en)): from **R06**, presentation to **R07 · Windows window** and **R08 · Weston retires texture** are parallel branches out of Weston.
3. **Return & reuse** ([Figure M3](#fig-m3-en)): **R08** emits **R09 · Return ACK**, which gates whether a later frame may reuse the underlying texture allocation.

Conventions used across all diagrams:
- **Solid lines** trace rendering or pixel content; **dashed lines** trace BufferQueue slots, handles or synchronization signals.
- **Follow the same ID**: identical handoff IDs and names link diagrams across pages—`R` for rendering/display, `IN` for input, and `ADB` for debugging.

<a id="fig-m1-en"></a>

### 1. App rendering → R06 · Physical CLIENT target

```mermaid
flowchart LR
  App["Android app"] --> GL["R01 · GLES draw"]
  App --> VK["R02 · Acquire swapchain image"]
  GL -->|"Gallium"| GPU["Windows GPU<br/>renders layer"]
  VK -->|"Dozen"| GPU
  GPU --> Tex["Shared texture"]
  GPU -->|"Write back as needed"| Plane["gralloc pixel plane"]
  Tex -->|"Sample"| SF["R05 · SF acquires layer"]
  Tex -.->|"broker"| Broker["R03 · Publish shared layer"]
  Broker -.->|"Generation, sync"| SF
  Plane --> SF
  App -.-> BQ["BufferQueue"]
  BQ -.->|"Slot, fence"| SF
  SF -->|"GPU composition"| Target["R06 · Physical CLIENT target"]
```

**Follow the same ID:** [R01 · GLES branch](core/GLES-MESA.md#fig-g1-en) · [R02 · Vulkan branch](core/VULKAN.md#fig-v1-en) · [R03 · broker publication](core/FRAME-BROKER.md#fig-b1-en) · [R05 · SF composition](core/SYSTEM-RENDERING.md#fig-s1-en) · [R06 · continue to display](#fig-m2-en)

GLES and Vulkan use Gallium and Dozen respectively to render via D3D12 / `/dev/dxg` on the Windows GPU. The app still queues its original BufferQueue slot. On the shared path, `input-broker` associates that acquisition with the matching GPU content generation.

<a id="fig-m2-en"></a>

### 2. R06 · Physical CLIENT target → R07 · Windows window (presentation) or R08 · Weston retires texture (return)

```mermaid
flowchart LR
  Target["R06 · Physical CLIENT target"] -->|"Shareable"| Tex["D3D12 texture"]
  Target -->|"Fallback"| Shm["CPU mirror / wl_shm"]
  Target -.-> HWC["Waydroid HWC"]
  HWC -.->|"Commit surface"| Weston["Nested Weston"]
  Tex -->|"Import, sample"| Weston
  Shm --> Weston
  Weston --> Parent["Parent WSLg"] --> Win["R07 · Windows window"]
  Weston -.-> Lease["R08 · Weston retires texture"]
```

**Follow the same ID:** [R06 · where the target comes from](#fig-m1-en) · [R06 · HWC handoff](core/DISPLAY.md#fig-d1-en) · [R08 · reuse after retirement](#fig-m3-en)

Sharing eligibility is checked independently for app layers and the final physical display target. For an eligible target, HWC uses `prepare_target` / `reuse` to bind the texture to the original Wayland buffer (carrier) and commits on the original surface. Presentation and retirement are separate branches out of Weston: the Windows window does not send pixels or completion signals back to the producer.

<a id="fig-m3-en"></a>

### 3. R08 · Weston retires texture → R09 · Return ACK → R06 · Physical CLIENT target for a later frame

```mermaid
flowchart LR
  Retired["R08 · Weston retires texture"] -.->|"Final GPU read complete"| Ack["R09 · Return ACK"]
  Ack -.-> Check{"Producer revisits slot:<br/>identity, layout and ACK match?"}
  Check -->|"Yes: reuse allocation"| Write["Write the later<br/>composed frame"]
  Check -->|"No: use a fresh texture"| Write
  Write --> Publish["Publish new generation"] -->|"To HWC"| Next["R06 · Physical CLIENT target"]
```

**Follow the same ID:** [R08 · retirement branch](#fig-m2-en) · [R09 · who sends the ACK](core/DISPLAY.md#fig-d1-en) · [R06 · present the next frame](#fig-m2-en)

This return path uses a Vulkan `CLIENT` target as its example:
- The producer reuses the **texture allocation** and writes the next frame’s pixels.
- When revisiting the slot, the producer checks **allocation identity, dimensions and stride**, and performs a **nonblocking** check for the previous generation’s ACK.
- With a missing or invalid ACK, the producer takes a fresh texture. `wl_buffer.release` releases the Wayland buffer; texture reuse also requires completion of the final GPU read.

See [Weston’s return signal](../src/weston/libweston/renderer-gl/texture-return.h), [Vulkan producer reuse and publication](../src/mesa/dzn/roles/sf/physical.inc), [application buffers and the broker](core/FRAME-BROKER.md#english), [system composition](core/SYSTEM-RENDERING.md#english) and [physical display](core/DISPLAY.md#english).

**Timing:** Application submission, SurfaceFlinger composition and Windows presentation are distinct events. Compare frame times at the same point for the same workload.

## Core modules (`core/`)

| Module | Key question | Summary |
|---|---|---|
| [Release files and routing](core/RELEASE.md#english) | Which process loads each artifact? | Build inputs, installed paths, HAL selection and platform components |
| [In-process glibc loader](core/ELF-BRIDGE.md#english) | How can a Bionic process load a Linux driver? | ELF mapping, guest TLS, ABI adapters and cross-process RO sharing |
| [EGL/GLES and Gallium D3D12](core/GLES-MESA.md#english) | How does GLES export a D3D12 texture? | `_angle` shims, pbuffer swap blit and Gallium texture/buffer pools |
| [Application buffers and the texture broker](core/FRAME-BROKER.md#english) | Why keep gralloc, generations and fences? | `input-broker` generation binding, lazy mirrors and BLAKE3 checks |
| [Physical display: Waydroid HWC to nested Weston](core/DISPLAY.md#english) | Who finishes reading the composed frame? | HWC wrapper, `wd-texture-attach-v1`, refresh inheritance and return ACK |
| [Android Vulkan HAL and Mesa Dozen](core/VULKAN.md#english) | Where do Android Vulkan, ASTC and D3D12 meet? | DZN ICD patches, WSI presentation, 14 ASTC footprints and build steps |
| [SurfaceFlinger, HWUI and system frame pacing](core/SYSTEM-RENDERING.md#english) | How is system UI composed, and what did 90 FPS measure? | Generation handoff, dead-upload elision, batch fences and 120 Hz pacing |
| [Video planes and bitmap interoperability](core/VIDEO-BITMAP.md#english) | Why can decoded video or a bitmap still be invisible? | Codec2 `YUV_420` policy, YV12-to-RGBA conversion and HWUI upload writeback |
| [Host runtime, build and deployment](core/HOST-RUNTIME.md#english) | How do host services, source builds and offline installation fit together? | `build.sh`, `deploy.sh`, systemd daemons and async handoffs |

## Miscellaneous optimizations (`misc/`)

| Module | Key question | Summary |
|---|---|---|
| [Weston window geometry and touch input](misc/WINDOW-INPUT.md#english) | How do input coordinates survive window resizing? | `-w fix`/`ratio`, `-m touch` pinch and uinput virtual touchscreen |
| [Optional SurfaceFlinger shader priming policy](misc/SF-PREWARM.md#english) | What does skipping shader priming trade for memory? | KernelSU module disabling boot priming to lower resident PSS |
| [Windows-to-Waydroid ADB forwarding](misc/ADB.md#english) | How does Windows reach a changing container IP? | Transient `127.0.0.1:15555` loopback proxy with `NoDelay=yes` |
| [Lossless Android screenshots](misc/SCREENCAP.md#english) | How do we speed up PNG without changing pixels? | Resolution-independent sRGB fast path, libdeflate encoding and batched writes |
| [Digitalis ARM64 application translation](misc/DIGITALIS.md#english) | Which parts of ARM translation do CC1 and short-leaf change? | Redundant flag elision, same-page leaf inlining and overlay install |
| [Image-specific GPU boot warning](misc/GPU-BOOT-WARNING.md#english) | Why does a working GPU trigger the warning? | Targeted fix for LineageOS 23.2 `services.jar` driver-name check |
| [KernelSU in the WSL kernel and container](misc/KERNELSU.md#english) | Why build for the WSL kernel instead of Android boot.img? | WSL2 `kernelsu.ko`, container cgroup handling in `ksud` and checks |

## Reproducing a comparison

Use the [pinned upstream revisions](../README.en.md#upstream-sources-used-by-the-current-version) and the read-only `diff -u` commands above, substituting the paths to your unpacked upstream trees. Compare same-path Mesa and Weston files against **clean upstream releases** (the bundled Weston build input already contains the attach hook). Compare the SF and recorder patches with their respective `frameworks/native` and Skia trees, and match the vendor HAL, `libgui` and JAR to binaries in the target image. The DZN ICD and Digitalis each follow separate upstream trees.
