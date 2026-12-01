# Android 无损截图

[模块地图](../README.md) · [English](#english) · [子项目详细说明](../../misc/screencap/README.md)

## 上游基准

对照 Android 系统镜像自带的 `/system/bin/screencap`；快速无损编码器基于上游 **libdeflate 1.23**。

## 修改原因

原生截图存在两段额外开销：小块写入会放大 ADB 传输往返等待，默认 PNG 编码开销也偏高。分别合并输出块并优化无损编码，可以明显缩短 Windows 端拿到完整 PNG 的耗时。

## 修改内容

- **PATH 拦截入口**：安装在 `/system_ext/bin/screencap` 的包装脚本优先于 `/system/bin/screencap` 响应调用。仅当参数恰好为 `-p` 时走快速路径，其余参数原样透传给系统工具。
- **任意分辨率 sRGB 快速编码**：快速路径先由平台工具抓出原始帧，在满足**任意正宽高、全不透明 sRGB `RGBA8888`** 时，使用 `waydroid-acc-png`（libdeflate level 1 + Sub 滤波）执行无损编码，并按大块（最多 256 KiB）合并写入 ADB。
- **自动回退**：像素布局不支持、尺寸无法安全表示或内存不足时，编码器在写出任何 PNG 字节前以退出码 `75` 返回，包装脚本随即调用原版 `/system/bin/screencap -p` 重新抓帧并合并输出块。

<a id="fig-a2-zh"></a>

**图 A2：从截图请求到 Windows 收到 PNG**

```mermaid
flowchart LR
  Session["ADB01 · 已授权 ADB 会话"] --> A["screencap -p"] --> B{"快速编码器可用？"}
  B -->|"可用"| C["抓原始帧"]
  C -->|"支持的像素布局"| D["无损 PNG 编码"]
  C -->|"不支持：返回 75"| E["原版 screencap -p<br/>重新抓帧"]
  B -->|"不可用"| E
  D --> F["分块输出 PNG"]
  E --> F
  F -->|"PNG"| G["ADB02 · Windows ADB 端"]
```

**同号接读：** [ADB01 · 请求前如何取得授权](ADB.md#fig-a1-zh) · [ADB02 · PNG 返回的通道](ADB.md#fig-a1-zh)

## 仍然存在的问题

回退路径（退出码 `75`）会重新触发一次屏幕抓取，因此拿到的是下一时刻的画面状态。对照动态画面的像素无损一致性时，必须固定同一份原始帧输入。

## 后续改进方向

增加 HDR 截图支持前，应先分别验证像素值、Alpha 通道、色彩空间元数据和平台解码器兼容性，再测量端到端延迟。

---

<a id="english"></a>

# Lossless Android screenshots

[Module map](../README.md#english) · [Detailed guide](../../misc/screencap/README.md#english)

## Upstream baseline

Reference baseline is `/system/bin/screencap` in the Android image; the fast lossless encoder builds on upstream **libdeflate 1.23**.

## Why change it?

Small writes compound ADB transfer latency, and stock PNG encoding adds CPU overhead. Coalescing writes and accelerating lossless compression address both halves of end-to-end delivery time.

## What changed?

- **PATH wrapper**: `/system_ext/bin/screencap` intercepts bare `screencap -p` calls while forwarding any other flags directly to `/system/bin/screencap`.
- **Resolution-independent sRGB fast path**: Captures a raw frame from the platform tool; when the frame is **fully opaque sRGB `RGBA8888` at any valid width and height**, `waydroid-acc-png` encodes it losslessly (PNG Sub filter + libdeflate level 1) and emits coalesced chunks (up to 256 KiB per write) to ADB.
- **Fallback**: For unsupported layouts, unrepresentable sizes or allocation failures, the encoder exits with code `75` before writing any PNG byte, and the wrapper recaptures via `/system/bin/screencap -p` with coalesced output.

<a id="fig-a2-en"></a>

**Figure A2: From capture request to PNG delivery on Windows**

```mermaid
flowchart LR
  Session["ADB01 · Authorized ADB session"] --> A["screencap -p"] --> B{"Fast encoder<br/>available?"}
  B -->|"Yes"| C["Capture raw frame"]
  C -->|"Supported layout"| D["Encode PNG"]
  C -->|"Unsupported: exit 75"| E["Stock screencap -p<br/>captures a frame"]
  B -->|"No"| E
  D --> F["Batched PNG output"]
  E --> F
  F -->|"PNG"| G["ADB02 · Windows ADB endpoint"]
```

**Follow the same ID:** [ADB01 · authorization before the request](ADB.md#fig-a1-en) · [ADB02 · PNG return transport](ADB.md#fig-a1-en)

## Remaining limitations

Because fallback recaptures a new screen state, pixel-exact comparisons of animated scenes must use the same fixed raw frame input.

## Next steps

Before adding HDR support, validate decoded pixels, alpha, color space metadata and platform decoding before measuring end-to-end latency.
