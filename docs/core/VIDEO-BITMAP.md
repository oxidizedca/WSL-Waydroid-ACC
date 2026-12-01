# 视频平面与位图互操作

[模块地图](../README.md) · [English](#english)

## 上游基准

测试镜像使用 FFmpeg Codec2 进行视频解码，通过 `AHardwareBuffer` 描述输出平面与步幅（stride）；应用侧 HWUI 位图上传则通过 GLES 执行。

## 修改原因

1. **视频平面**：解码输出的 YUV 多平面必须按匹配的颜色标准（如 BT.601 / BT.709 / BT.2020）和量化范围（limited / full）采样，否则容易出现偏色或黑屏。
2. **位图上传**：HWUI 上传位图时会把图像写入绑定到 `AHardwareBuffer` 的临时纹理；由于 Mesa 的影子纹理不直接与 AHB 共享存储，需要保证 GPU 与 CPU 读者看到同一份已上传像素。

## 修改内容

- **Codec2 像素格式策略**：镜像在 `early-boot` 阶段设置 `debug.ffmpeg-codec2.pixel_format=YUV_420`，统一向解码器请求 `YUV_420` 输出。
- **YV12 平面转 RGBA**：GLES 导入路径识别到 `YV12` 格式的 `AHardwareBuffer` 后，读取其平面、步幅和 `dataspace`，通过 `libyuv` 按对应的色域矩阵与范围转换为 RGBA，并复用每线程独立的暂存缓冲以减少重复分配。
- **位图上传写回同步**：在 `GrallocUploadTh` 上传线程上匹配当前 GLES 上下文、绑定纹理和完整 `RGBA8888` 上传布局（`glTexSubImage2D`），将上传的像素同步写回对应的 Android 缓冲内存，使 CPU 读者也能观察到相同内容。

源码入口：[Codec2 boot policy](../../src/services/decoder-output.rc) · [YV12](../../src/acc/yv12.h) · [bitmap](../../src/acc/bitmap.h)

## 仍然存在的问题

- 可用路径取决于平面布局、`dataspace` 以及缓冲区的 CPU 映射权限。
- 受保护输入不进入普通共享、CPU 读取或转换路径；拒绝后能否播放取决于原图形路径。该环境尚未验证端到端受保护 DRM 显示。

## 后续改进方向

- 使用已知标准色条测试不同 `dataspace`、行跨度（stride）和 HDR 输出。
- 分别核对解码器原始输出帧与最终 GPU 采样像素，以便明确区分 codec 解码问题和纹理导入端问题。

---

<a id="english"></a>

# Video planes and bitmap interoperability

[Module map](../README.md#english)

## Upstream baseline

The image decodes video with FFmpeg Codec2 and describes output planes and strides via `AHardwareBuffer`; HWUI bitmap uploads run over GLES.

## Why change it?

1. **Video planes**: Decoded YUV planes must be sampled with the matching color standard (BT.601 / BT.709 / BT.2020) and range (limited / full) to avoid wrong colors or black frames.
2. **Bitmap uploads**: HWUI uploads decoded bitmaps into a temporary texture bound to an `AHardwareBuffer`. Because Mesa’s shadow texture does not share backing storage with the AHB, GPU and CPU readers must observe the same uploaded pixels.

## What changed?

- **Codec2 output policy**: An `early-boot` init rule sets `debug.ffmpeg-codec2.pixel_format=YUV_420` so Codec2 outputs `YUV_420`.
- **YV12-to-RGBA conversion**: When GLES import sees a `YV12` `AHardwareBuffer`, it reads plane strides and `dataspace`, converts to RGBA via `libyuv` using the matching color matrix and range, and reuses a per-thread scratch buffer.
- **Bitmap upload writeback**: On `GrallocUploadTh`, the shim matches the current GLES context, bound texture and full `RGBA8888` upload layout (`glTexSubImage2D`), then copies the uploaded pixels back into the Android buffer so CPU readers see the same contents.

Source entry points: [Codec2 boot policy](../../src/services/decoder-output.rc) · [YV12](../../src/acc/yv12.h) · [bitmap](../../src/acc/bitmap.h)

## Remaining limitations

- Eligibility depends on plane layout, `dataspace` and CPU mapping permissions.
- Protected inputs are rejected by ordinary sharing, CPU reads and conversion. Playback then depends on the original path; end-to-end protected DRM display is unverified.

## Next steps

- Test known color bars across dataspaces, strides and HDR outputs.
- Inspect decoded frames and sampled pixels separately to isolate codec issues from import issues.
