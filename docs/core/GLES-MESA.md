# EGL/GLES 转接与 Gallium D3D12

[模块地图](../README.md) · [English](#english)

## 上游基准

Mesa 26.0.8（`60e95b78`）提供无窗口系统（surfaceless）的 EGL 和 Gallium D3D12 驱动；Android 侧则通过 `ANativeWindow` 和 BufferQueue 管理帧槽位与交帧。

## 修改原因

Gallium 在 surfaceless EGL 的 pbuffer 中完成绘制后，图像尚未绑定到 Android 窗口槽位。下游消费者既需要取得 GPU 像素，也需要可靠的完成信号来判断何时可读。

## 修改内容

- **ASTC 着色器输入**：Android Gallium 包含 28 份与 Mesa 26.0.8 匹配的预生成 NIR（14 种二维块规格，线性与 sRGB 各一份）。[来源与二进制格式](../../vendor/mesa-26.0.8-astc-rgba8.md)。这是 GLES 驱动的实现，与 DZN HAL 的 ASTC 工作区是否共享是独立问题。

- **EGL/GLES 转接与窗口导出**：EGL/GLES 转接库以镜像约定的 `_angle` 入口接入 Android。建窗时保存 `ANativeWindow`，实际绘制落在 Mesa pbuffer 上；在 `eglSwapBuffers` 时调用 `app_window_export_window`，按所需方向通过 GPU blit 写入可共享资源，并分别导出**纹理 fd**（图像句柄）和**完成 fd**（可读同步信号）。对于物理 `CLIENT` 合成目标，`physical_snapshot_recycle` 是 Android Gallium 导出的 GLES RenderEngine 入口。Vulkan RenderEngine 则用 [SF HAL](../../src/mesa/dzn/roles/sf/physical.inc)；两者在生产端独立，共用 [Weston 读完后的归还信号](../../src/weston/libweston/renderer-gl/texture-return.h)。
- **Gallium D3D12 缓冲与纹理池**：
  - **普通缓冲子分配**：普通 `DEFAULT` buffer 的子分配上限为 **64 KiB**，这些子分配在独立 **64 MiB** 缓冲堆中管理。
  - **私有颜色纹理池**：设备内按格式、尺寸、mip 层数、数组层数和采样数做**精确复用**；按驱动支持的尺寸接受 `RGBA8`、`BGRA8`、`R8` 和 `RG8` 纹理（含矩形、数组与 MSAA 目标）。纹理池保留预算为 **960 MiB**、最多 **8192** 项。

纹理池中的所有规格共用一条 LRU 队列；只有没有外部引用且 GPU 已用完的条目才能淘汰。对于可用计算着色器解码的完整 ASTC 基级上传，同一块规格和色彩编码首次走原路径，后续可复用计算着色器；选择与纹理面积无关。

EGL 按原生窗口报告的宽高创建窗口 surface。CPU 回退按锁定窗口的 RGBA8888/RGBX8888 格式、实际宽高和 stride 逐行翻转复制，只写可见交集。共享目标预分配按实际导出尺寸准备一张尚未发布的备用纹理；没有同规格备用时照常分配。

源码入口：[EGL window](../../src/acc/egl_shim.c) · [GLES dispatch](../../src/acc/gles_shim.c) · [export](../../src/mesa/src/mesa/state_tracker/st_cb_readpixels.c) · [allocator](../../src/mesa/src/gallium/drivers/d3d12/d3d12_bufmgr.cpp)

<a id="fig-g1-zh"></a>

**图 G1：从 GLES 绘制到纹理发布**

```mermaid
flowchart LR
  A["R01 · GLES 绘制"] --> B["Gallium / D3D12<br/>pbuffer 绘制"]
  B -->|"eglSwapBuffers"| C["GPU blit 至共享纹理"]
  C --> D["纹理 fd：图像"]
  C -.-> E["完成 fd：何时可读"]
  D --> F["R03 · 发布共享图层"]
  E -.-> F
```

**同号接读：** [R01 · 回到应用绘制总览](../README.md#fig-m1-zh) · [R03 · 继续看发布与排队](FRAME-BROKER.md#fig-b1-zh)

### 离屏验证数据

- **纹理池容量与驱逐测试**：归还 24 张纹理后穿插 1024 种其他规格请求，再重新请求原规格时命中 **24/24**；当池中保留量已达 **958 MiB** 时，超出 960 MiB 预算的下一笔请求会绕过纹理池直接走独立分配。

## 仍然存在的问题

- 共享导出仍需要一次额外的 GPU blit 开销。
- 这里的纹理池仅保留已退役的 Gallium 分配；DZN（Vulkan）的设备内存由独立的分配路径管理。

## 后续改进方向

- 对首次使用与稳定期分别统计分配次数、GPU 就绪时间及显存峰值；在扩大导出纹理池前，先为每一类消费者建立“最后一次读取已完成”的判据。
- 对上传暂存区（upload staging），可按对齐和完成 fence 切片，测量从 CPU 写入到 GPU 首次使用的时间。
- 对首帧绘制尖峰，先分别计量着色器变体输入、PSO 状态以及创建管线时线程实际占用的 CPU 时间，再决定有界缓存或预热策略。

---

<a id="english"></a>

# EGL/GLES and Gallium D3D12

[Module map](../README.md#english)

## Upstream baseline

Mesa 26.0.8 (`60e95b78`) provides surfaceless EGL and Gallium D3D12. Android presents frames through `ANativeWindow` and BufferQueue.

## Why change it?

A rendered pbuffer must be associated with an Android BufferQueue slot, and its consumer needs both the GPU image and a signal indicating when pixels are ready to read.

## What changed?

- **ASTC shader inputs:** Guest Gallium embeds 28 pre-generated NIR variants for Mesa 26.0.8 (14 two-dimensional footprints, linear and sRGB). See [source and format](../../vendor/mesa-26.0.8-astc-rgba8.md). This is separate from ASTC scratch allocation in the Vulkan HAL.

- **EGL/GLES bridges and export**: The EGL/GLES shims use the image’s `_angle` entry points. Window creation retains the native window while draws target a Mesa pbuffer. On `eglSwapBuffers`, `app_window_export_window` blits into a shareable resource in the required orientation and exports separate texture and completion FDs. For physical `CLIENT` composition targets, `physical_snapshot_recycle` is the guest Gallium entry for GLES RenderEngine. The [Vulkan SF producer](../../src/mesa/dzn/roles/sf/physical.inc) is separate; both wait for the [same Weston retirement signal](../../src/weston/libweston/renderer-gl/texture-return.h) before reusing an allocation.
- **Gallium D3D12 pools**:
  - **Buffer suballocation**: Ordinary `DEFAULT` buffers suballocate up to **64 KiB** inside a dedicated **64 MiB** buffer heap.
  - **Private color texture pool**: Device-local pooling matches format, dimensions, mip levels, array layers and sample count exactly. It accepts `RGBA8`, `BGRA8`, `R8` and `RG8` at driver-supported dimensions, including rectangular, array and MSAA targets, within a **960 MiB** / **8192-slot** retention budget.

All pooled shapes share one LRU queue. Eviction requires both an idle GPU fence and no external references. For full base-level ASTC uploads eligible for compute decoding, the first upload for each block format and color encoding in a context uses the existing fallback; subsequent uploads can use the compute shader regardless of texture area.

EGL creates window surfaces at the dimensions reported by the native window. Its CPU fallback copies flipped rows within the visible intersection using the locked RGBA8888/RGBX8888 layout and stride. Shared-target preallocation prepares one unpublished spare at the export dimensions and uses a normal allocation on a miss.

Source entry points: [EGL window](../../src/acc/egl_shim.c) · [GLES dispatch](../../src/acc/gles_shim.c) · [export](../../src/mesa/src/mesa/state_tracker/st_cb_readpixels.c) · [allocator](../../src/mesa/src/gallium/drivers/d3d12/d3d12_bufmgr.cpp)

<a id="fig-g1-en"></a>

**Figure G1: From GLES draw to texture publication**

```mermaid
flowchart LR
  A["R01 · GLES draw"] --> B["Gallium / D3D12<br/>render to pbuffer"]
  B -->|"eglSwapBuffers"| C["GPU blit to<br/>shared texture"]
  C --> D["Texture FD: image"]
  C -.-> E["Ready FD: when readable"]
  D --> F["R03 · Publish shared layer"]
  E -.-> F
```

**Follow the same ID:** [R01 · app rendering overview](../README.md#fig-m1-en) · [R03 · continue to publication and queueing](FRAME-BROKER.md#fig-b1-en)

### Offscreen validation

- **Pool retention and budget**: Returning 24 textures, cycling through 1024 different specifications and requesting the originals again yielded **24/24** hits. With **958 MiB** retained, a subsequent request exceeding the 960 MiB budget bypassed the pool.

## Remaining limitations

- Export still incurs a GPU blit.
- The pool retains retired Gallium allocations only; DZN manages Vulkan device memory separately.

## Next steps

- Measure allocations, GPU-ready time and peak memory separately for first use and steady state, and establish a last-reader completion condition before extending export pooling.
- For upload staging, evaluate aligned slices retired by completion fences and time CPU writes through first GPU use.
- For first-draw spikes, measure shader variant inputs, PSO state and pipeline creation CPU time before choosing a bounded cache or prewarming policy.
