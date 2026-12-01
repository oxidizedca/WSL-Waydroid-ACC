# Vulkan 系统合成：使用普通 RGBA 光标

[English](#english)

## 背景与原理

当前设备虽然可以分配 BGRA 光标缓冲区，但 Vulkan RenderEngine 无法稳定采样它。本修补让目标 Waydroid 镜像的 64 位 `Surface::IsCursorPlaneCompatibilitySupported()` 固定返回 `false`，使 Android 自行选用配套的普通 RGBA 位图、surface 格式与非光标专用 usage。

- **不会禁用指针输入**，也不会修改通用 gralloc 能力。
- **图形运行包随附与目标镜像匹配的 libgui**；下面的工具供针对同一镜像单独生成、校验或维护它。
- **等效源码方向**：在可重编的 AOSP 产品树中，应将 `libgui` 的只读 aconfig 标志 `com.android.graphics.libgui.flags.cursor_plane_compatibility` 设为 `disabled` 并重建消费该标志的库（无法靠运行时 `setprop` 切换）。

## 定版二进制修补与部署

[生成器](make_libgui.py)通过已安装上层 `libgui` 的动态符号表与 ELF 可执行段精确定位该谓词函数，严格核对输入 SHA-256、目标指令与输出 SHA-256（不靠猜测固定偏移，不包含 Android 二进制，也不适用于其他镜像版本）。

> [!CAUTION]
> **`system.img` 里的原始 `libgui` 与当前 overlay 原件不同**，切勿直接用镜像文件替代备份。

在 WSL 本目录下执行（需要 Python 3 和 `binutils`；请先保存应用进度，脚本仅在容器停止且 overlay 已卸载时写入，且不保存启动参数）：

```bash
sudo bash deploy.sh verify
sudo systemctl stop waydroid-container.service
sudo bash deploy.sh install       # 如需恢复原文件则改用 restore
sudo waydroid-acc-start           # 如有自定义窗口/鼠标参数，沿用平时的参数
```

- **持久化与备份**：修改写入 Waydroid 可写系统层，容器重启后依然生效，不依赖源码仓库、启动挂载或 KernelSU；安装前原文件备份至 `/var/lib/waydroid/wsl-waydroid-acc/cursor-rgba/original.so`。
- **升级注意**：升级系统镜像或替换 `libgui` 前请先运行 `restore` 并重新评估；遇到未知哈希时脚本会拒绝写入。实机验收与其他格式限制见 [VULKAN.md](../../docs/core/VULKAN.md) 与 [SYSTEM-RENDERING.md](../../docs/core/SYSTEM-RENDERING.md)。

---

<a id="english"></a>

# Vulkan system composition: ordinary RGBA cursor

## Background

Although this device can allocate a BGRA cursor buffer, Vulkan RenderEngine cannot reliably sample it. Returning `false` from the 64-bit `Surface::IsCursorPlaneCompatibilitySupported()` lets Android fall back to a matching RGBA bitmap, surface format and non-cursor usage.

- Neither pointer input nor general gralloc capabilities are disabled.
- The release bundles the matching libgui. The standalone tools below generate, check or maintain it for this image and its writable overlay.
- **Source equivalent**: In a source-built Waydroid tree, disable the read-only `libgui` aconfig flag `com.android.graphics.libgui.flags.cursor_plane_compatibility` at build time (runtime `setprop` cannot toggle it).

## Targeted backport and deployment

The [generator](make_libgui.py) locates the exported symbol in the exact known overlay `libgui`, verifies both input/output SHA-256 digests and target instructions, and patches only the return value (no Android binaries are redistributed).

> [!CAUTION]
> The pre-fix file in `overlay` differs from the raw `libgui` inside `system.img`; always restore from the backup (`restore`), never from `system.img`.

Run in WSL from this directory (requires Python 3 and `binutils`; save app state before stopping the container, and pass your usual launcher flags):

```bash
sudo bash deploy.sh verify
sudo systemctl stop waydroid-container.service
sudo bash deploy.sh install       # use restore instead of install to revert
sudo waydroid-acc-start           # include your usual -w / -r / -m options if any
```

The fix persists in Waydroid’s writable overlay (backed up to `/var/lib/waydroid/wsl-waydroid-acc/cursor-rgba/original.so`). Restore before upgrading the system image.
