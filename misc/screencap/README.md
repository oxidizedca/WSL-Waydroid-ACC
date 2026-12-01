# Android 截图：编码、回退与测量

[模块概览](../../docs/misc/SCREENCAP.md) · [English](#english)

入口包装脚本和编码器随[运行包](../../README.md#3-部署流程)一起安装；源码维护位置见下方链接。

## 从平台抓帧到 PNG

1. **入口分流**：`/system_ext/bin/screencap` 通过 `PATH` 优先截获调用。当参数**恰好为 `-p`** 时，先由平台工具输出原始帧；其他参数直接透传给原生工具。
2. **任意分辨率 sRGB 快速编码**：仅接受 **任意正宽高、全不透明的 sRGB `RGBA8888`**。编码器逐行校验 alpha 通道，使用 PNG Sub 滤波和 `libdeflate` level 1 压缩，将同一 zlib 流按最多 4 MiB 切分为连续 IDAT 块，保留 sRGB 元数据与每块 CRC，并按最大 **256 KiB** 分块合并输出。
3. **自动回退**：像素布局不支持、尺寸无法安全表示或内存不足时，编码器在写出任何 PNG 字节前以退出码 `75` 返回；入口脚本随即改用 `/system/bin/screencap -p` 重新抓取完整一帧，并同样合并输出块。

源码与清单：[encoder](../../src/tools/adb-png.c) · [command wrapper](../../src/services/screencap) · [upstream manifest](../../vendor/SHA256SUMS)

## 检查像素与延迟

在 Windows 使用支持二进制重定向的终端（如 PowerShell / cmd 以外的二进制安全通道或 Git Bash）执行：

```bash
adb -s 127.0.0.1:15555 exec-out screencap -p > frame.png
```

建议将**像素/透明度/色彩空间校验**（固定同一原始输入）与**抓帧/编码/传输/解码分段计时**分开执行。注意：回退路径会重新抓帧，因此动态画面连续两次截图不能直接用来逐像素比对。

---

<a id="english"></a>

# Android screenshots: encoding, fallback and measurement

[Overview](../../docs/misc/SCREENCAP.md#english)

The [runtime package](../../README.en.md#3-deployment) installs both the wrapper and fast PNG encoder.

## From platform capture to PNG

1. **Wrapper dispatch**: `/system_ext/bin/screencap` intercepts calls via `PATH`. For bare `-p`, it requests a raw frame from the platform tool; all other arguments pass straight through.
2. **Resolution-independent sRGB fast path**: Accepts **fully opaque sRGB `RGBA8888` at any valid width and height**. It verifies alpha row by row, applies the PNG Sub filter, compresses with `libdeflate` level 1, splits one zlib stream into consecutive IDAT chunks of up to 4 MiB, preserves sRGB metadata and per-chunk CRCs, and coalesces output up to **256 KiB** per write.
3. **Fallback**: On unsupported inputs, the encoder exits `75` before emitting any PNG byte, and the wrapper recaptures via `/system/bin/screencap -p` with coalesced writes.

Source and manifests: [encoder](../../src/tools/adb-png.c) · [command wrapper](../../src/services/screencap) · [upstream manifest](../../vendor/SHA256SUMS)

## Checking pixels and latency

In a binary-safe Windows shell run:

```bash
adb -s 127.0.0.1:15555 exec-out screencap -p > frame.png
```

Compare decoded pixels, alpha and color space against a fixed raw frame, and measure capture, encoding, transfer and decoding separately. Because fallback recaptures a new frame, two consecutive captures of an animated scene are not a pixel reference.
