# Android Vulkan HAL 与 Mesa Dozen

[模块地图](../README.md) · [English](#english)

> [!NOTE]
> Vulkan 分流器、三个角色后端与 DZN ICD 随运行包交付；[发行组成](RELEASE.md)区分了已启用路径与只存在于 ICD 的能力。

## 上游基准

Mesa Dozen（DZN）以 D3D12 为后端实现 Vulkan。ICD 基于 Mesa **26.3.0**（`0a6fa60a`）；Android HAL 的 ASTC 查找表（LUT）生成器复用 Mesa **26.0.8** 的工具代码。

## 修改原因

Android 应用不仅需要符合标准的 Vulkan 设备，还要求驱动能够配合 `ANativeWindow` 完成缓冲区获取、呈现与归还。对于 D3D12 硬件无法原生采样的 ASTC 纹理格式，格式能力查询、内存需求计算和着色器实际采样必须描述同一套后备实现。

## 修改内容

- **设备与管线（ICD 补丁）**：
  - Android HAL（`vulkan.pastel.so`）通过 glibc 加载器装入 DZN ICD（`libvulkan_dzn.so`）。
  - 根签名切换后重新上传推送常量（push constants），避免跨管线布局切换后读到被 D3D12 重置的常量。
  - 在支持 Shader Model 6.6 与 wave operations 等能力的设备上开放 **Vulkan 1.3**。
  - 管线状态对象（PSO）磁盘缓存命中后逐项核对所需着色器阶段：若某阶段 DXIL 已被淘汰导致缺失，则释放部分结果并按缓存未命中重新编译；仅将真正的内存分配失败返回给调用方。
- **窗口呈现（WSI）**：
  - 为 Android 窗口槽保留对应的 Vulkan 图像，严格遵守 acquire fence 与提交信号量。
  - 合格窗口通过 GPU 复制并导出可共享资源，且按槽复用命令池、fence 等提交对象；兼容路径则等待 GPU 完成后按实际行跨度（stride）写回 `AHardwareBuffer`。
- **ASTC 计算着色器解码后备**：
  - 支持 **14 种二维块尺寸**，按 mip 级别、数组层和块边界寻址；保留原始压缩块以支持回读。
  - 线性格式解码到 `FP16` 背衬图像，sRGB 格式解码到 `RGBA8 sRGB` 背衬图像。
  - 当前 HAL 为每张图像保留 LUT、解码管线和临时缓冲。设备级共享 LUT、4×4 sRGB 直写与命令缓冲级暂存复用属于后续方向。

源码入口：[分流器](../../src/mesa/dzn/hal/system-router.c) · [各角色 WSI](../../src/mesa/dzn/roles/) · [ASTC](../../src/mesa/dzn/hal/narrow.c) · [ICD series](../../src/mesa/dzn/patches/series)

<a id="fig-v1-zh"></a>

**图 V1：Vulkan 窗口图像如何入队**

```mermaid
flowchart LR
  A["R02 · 取得交换链图像"] --> B["DZN / D3D12<br/>GPU 绘制"]
  B --> C["呈现：等待信号量"]
  C -->|"可共享"| D["GPU 复制并导出"]
  C -->|"兼容路径"| E["等 GPU 完成<br/>按行跨度写 AHB"]
  D --> F["R04 · 排队原窗口槽"]
  E --> F
  F --> G["R05 · SF 取得图层"]
```

**同号接读：** [R02 · 回到 Vulkan 分支](../README.md#fig-m1-zh) · [R04 · 窗口槽如何交接](FRAME-BROKER.md#fig-b1-zh) · [R05 · 继续看合成](SYSTEM-RENDERING.md#fig-s1-zh)

### 实测与验收数据

- **双 ABI 窗口呈现**：x86_64 和经 Digitalis 转译的 ARM64 应用均已验证共享纹理呈现和 CPU 镜像的按需生成。
- **ASTC 解码一致性**：ASTC 6×6 sRGB 在两种 ABI 上各核对六级 mip 共 **1365 个**采样像素，结果与 `astcenc` 解码后经原生 sRGB 图像采样完全一致。

<a id="build-dzn"></a>

### 构建 ICD 与 Android HAL

从仓库根目录执行 `bash scripts/build.sh --no-deploy`，可生成三个角色的 HAL、公开入口和应用了 [series](../../src/mesa/dzn/patches/series) 的 ICD。主构建按[工具链清单](../../toolchains/source.txt)准备依赖，产物位于 `out/build/runtime/android/vendor/lib64/`。只编某个组件时，选择对应命令：

```bash
bash scripts/components/build-dzn-icd.sh
ANDROID_NDK_HOME="/path/to/android-ndk-r27c" bash scripts/components/build-dzn-hal.sh "/path/to/mesa-26.0.8"
```

单编 HAL 时，将示例路径替换为 NDK r27c 与 Mesa 26.0.8 的实际目录，并确保 `glslang` 或 `glslangValidator` 在 PATH 中。单编产物默认位于 `out/build/android/vendor/lib64/`；[发行清单](RELEASE.md)列出最终路径。

## 仍然存在的问题

- ASTC 后备仅接受最优平铺（optimal tiling）、单采样的二维图像，宽高各不超过 **4096**、最多 **13 级** mip；数组层数同时受背衬图像与存储缓冲（SSBO）容量限制。
- 三维 ASTC 压缩块仍需要独立的寻址与采样实现。
- 临时工作区、原始压缩块副本和最终解码背衬图像各自占用内存，预算应按用途和存活期分开统计。

## 后续改进方向

- 按实际上传字节数和格式统计直写未命中原因，优先扩展占比最高的规格；使用非整块边缘、局部更新、sRGB、跨提交与双队列用例回归验证，扩大工作区或缓存上限前先测量峰值内存与首帧等待。
- 若把 broker 的旧代清理移到 ACK 之后，需同时测量「发布至 ACK」和「发布至消费者取回（GET）」，以区分真正缩短交接耗时还是把等待转移到了下一笔请求。两组都需要覆盖立即取回与延迟取回。

---

<a id="english"></a>

# Android Vulkan HAL and Mesa Dozen

[Module map](../README.md#english)

> [!NOTE]
> The release ships the dispatcher, three role HALs and Dozen. See [release scope](RELEASE.md#english) for the distinction between HAL behavior and ICD capabilities.

## Upstream baseline

Mesa Dozen (DZN) implements Vulkan on D3D12. The ICD targets Mesa **26.3.0** (`0a6fa60a`); the Android HAL’s ASTC LUT generator uses Mesa **26.0.8** utilities.

## Why change it?

Android applications need both a compliant Vulkan device and a driver that acquires, presents and releases `ANativeWindow` buffers. For ASTC formats without native hardware sampling, format queries, memory requirements and sampled pixels must agree on the same backing implementation.

## What changed?

- **Devices and pipelines (ICD patches)**:
  - The Android HAL (`vulkan.pastel.so`) loads the DZN ICD (`libvulkan_dzn.so`) via the in-process glibc loader.
  - Re-uploads push constants after root-signature changes so draws after pipeline-layout switches do not read reset D3D12 root constants.
  - Exposes **Vulkan 1.3** when Shader Model 6.6, wave operations and related capabilities are present.
  - Validates every required shader stage on PSO disk-cache hits: if any stage’s DXIL was evicted, partial results are freed and the pipeline recompiles as a cache miss; genuine allocation failures propagate to the caller.
- **Window presentation (WSI)**:
  - Associates Vulkan images with Android window slots while honoring acquire fences and submission semaphores.
  - Eligible windows copy and export shared resources on the GPU and reuse per-slot submission objects; the fallback path waits for GPU completion and copies into `AHardwareBuffer` using its actual row stride.
- **ASTC compute-shader fallback**:
  - Covers **14 2D block footprints** across mip levels, array layers and partial block edges while keeping compressed blocks for readback.
  - Linear formats decode to `FP16` backing images; sRGB formats decode to `RGBA8 sRGB`.
  - The shipping HAL keeps the LUT, pipeline and scratch per image. Device-shared LUTs, direct 4×4 sRGB writes and command-scoped scratch are candidates.

Sources: [dispatcher](../../src/mesa/dzn/hal/system-router.c) · [role WSI](../../src/mesa/dzn/roles/) · [ASTC](../../src/mesa/dzn/hal/narrow.c) · [ICD series](../../src/mesa/dzn/patches/series)

<a id="fig-v1-en"></a>

**Figure V1: How a Vulkan window image is queued**

```mermaid
flowchart LR
  A["R02 · Acquire swapchain image"] --> B["DZN / D3D12<br/>GPU renders"]
  B --> C["Present:<br/>wait on semaphores"]
  C -->|"Shareable"| D["GPU copy and export"]
  C -->|"Fallback"| E["Wait for GPU;<br/>write AHB by stride"]
  D --> F["R04 · Queue original slot"]
  E --> F
  F --> G["R05 · SF acquires layer"]
```

**Follow the same ID:** [R02 · Vulkan branch overview](../README.md#fig-m1-en) · [R04 · window slot handoff](FRAME-BROKER.md#fig-b1-en) · [R05 · continue to composition](SYSTEM-RENDERING.md#fig-s1-en)

### Validation and measurements

- **Window presentation on both ABIs**: Shared-texture presentation and deferred CPU mirroring were verified with both x86_64 apps and ARM64 apps running through Digitalis.
- **ASTC accuracy**: For ASTC 6×6 sRGB, all **1365** sampled pixels across six mip levels matched an `astcenc`-decoded native sRGB reference on both ABIs.

**Build:** From the checkout root, run `bash scripts/build.sh --no-deploy` for the three role HALs, dispatcher and patched ICD in `out/build/runtime/android/vendor/lib64/`. The main build prepares its dependencies from the [toolchain manifest](../../toolchains/source.txt). To build one component instead, use the corresponding command:

```bash
bash scripts/components/build-dzn-icd.sh
ANDROID_NDK_HOME="/path/to/android-ndk-r27c" bash scripts/components/build-dzn-hal.sh "/path/to/mesa-26.0.8"
```

For the standalone HAL, substitute the paths to NDK r27c and Mesa 26.0.8 sources and make `glslang` or `glslangValidator` available on PATH. Standalone outputs default to `out/build/android/vendor/lib64/`; see [release contents and role routing](RELEASE.md#english).

## Remaining limitations

- The ASTC fallback accepts optimal-tiled, single-sample 2D images up to **4096** per axis and **13 mip levels**; array layers are bounded by backing image and SSBO capacity.
- 3D compressed blocks require separate addressing and sampling logic.
- Scratch, original compressed blocks and final backing images have separate lifetimes and should be budgeted individually.

## Next steps

- Rank direct-write misses by uploaded bytes and format; validate edge blocks, partial updates, sRGB, overlapping submissions and two-queue operation, and measure peak memory and first-frame stalls before raising scratch or cache limits.
- If moving broker retirement after ACK, measure both publish-to-ACK and publish-to-consumer-GET to distinguish genuine handoff savings from shifted wait time. Test immediate and delayed GET separately.
