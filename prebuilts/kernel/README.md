# WSL2 内核与模块盘

[English](#english)

本目录提供配套的 x86-64 WSL2 内核和模块盘，内核版本为 `7.3.4-microsoft-standard-WSL2`。在 Windows 的 `.wslconfig` 中，`[wsl2]` 下的 `kernel` 指向内核文件，`kernelModules` 指向同一构建的 VHDX 模块盘。

## 构建来源

- **WSL2 移植项目**：[ZoeHao2026/wsl-kernel-7.2.8](https://github.com/ZoeHao2026/wsl-kernel-7.2.8)（仓库名沿用 7.2.8）。此构建的标签为 `v7.3.4-wsl-kernel.2`，checkout 为 [`d090400775412415b0fbcd02433519b88321fff9`](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/tree/d090400775412415b0fbcd02433519b88321fff9)。
- **Linux 源码**：[Linux 7.3.4 源码包](https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.4.tar.xz)，配合上述 checkout 的 WSL2 补丁。
- **内核 GNU Build ID**：`c5351b2934ad51292a6fae90950a77a1552b2e54`。

## 相较于上游的内核配置改动

以下是本构建相对[上游 WSL2 配置](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/blob/d090400775412415b0fbcd02433519b88321fff9/config/config-7.3.4-wsl)的配置片段，依次列出 Binder、virtio 共享缓冲区、DMA-BUF 堆和 DRM 显示选项。`CONFIG_ANDROID_BINDER_DEVICES=""` 表示不预设 Binder 设备名，由 binderfs 按需创建设备。

```config
CONFIG_ANDROID_BINDER_IPC=y
CONFIG_ANDROID_BINDERFS=y
CONFIG_ANDROID_BINDER_DEVICES=""

CONFIG_VIRTIO_DMA_SHARED_BUFFER=m

CONFIG_DMABUF_HEAPS=y
CONFIG_DMABUF_HEAPS_SYSTEM=y
CONFIG_DMABUF_HEAPS_SYSTEM_CC_SHARED=y

CONFIG_DRM_VIRTIO_GPU=m
CONFIG_DRM_VIRTIO_GPU_KMS=y
CONFIG_DRM_VKMS=m
```

## 文件与完整性校验

| 文件 | 用途 | SHA-256 |
| --- | --- | --- |
| `kernel-7.3.4-WSL2` | WSL2 启动内核（bzImage） | `a0a2e44202f3a956a54839e93b42e88bee9839a6cbca7ca6e9556b63ce8ea8da` |
| `kernel-modules-7.3.4-WSL2.vhdx` | 与该内核匹配的模块盘 | `4fb2a5aaa29646633cd72c8b759404c56ae47c9a922b276867b78793a49e19ed` |

从仓库根目录执行以下命令。第一步通过 Git LFS 取回模块盘，第二步用本目录的 [SHA256SUMS](SHA256SUMS) 校验两个文件：

```bash
git lfs pull --include="prebuilts/kernel/*.vhdx"
(cd prebuilts/kernel && sha256sum --check SHA256SUMS)
```

## English

This directory contains a matching x86-64 WSL2 kernel and modules disk for kernel release `7.3.4-microsoft-standard-WSL2`. In the `[wsl2]` section of the Windows `.wslconfig`, set `kernel` to the bzImage and `kernelModules` to the VHDX from the same build.

### Build source

- **WSL2 port:** [ZoeHao2026/wsl-kernel-7.2.8](https://github.com/ZoeHao2026/wsl-kernel-7.2.8) (the project retains its 7.2.8 repository name), tag `v7.3.4-wsl-kernel.2`, checkout [`d090400775412415b0fbcd02433519b88321fff9`](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/tree/d090400775412415b0fbcd02433519b88321fff9).
- **Linux source:** [Linux 7.3.4 source archive](https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.3.4.tar.xz), with the WSL2 patches from that checkout.
- **Kernel GNU Build ID:** `c5351b2934ad51292a6fae90950a77a1552b2e54`.

### Kernel configuration changes relative to upstream

This fragment shows the changes to the [upstream WSL2 configuration](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/blob/d090400775412415b0fbcd02433519b88321fff9/config/config-7.3.4-wsl), grouped by Binder, virtio shared buffers, DMA-BUF heaps and DRM display support. `CONFIG_ANDROID_BINDER_DEVICES=""` leaves the list of static Binder devices empty; devices are created through binderfs as needed.

```config
CONFIG_ANDROID_BINDER_IPC=y
CONFIG_ANDROID_BINDERFS=y
CONFIG_ANDROID_BINDER_DEVICES=""

CONFIG_VIRTIO_DMA_SHARED_BUFFER=m

CONFIG_DMABUF_HEAPS=y
CONFIG_DMABUF_HEAPS_SYSTEM=y
CONFIG_DMABUF_HEAPS_SYSTEM_CC_SHARED=y

CONFIG_DRM_VIRTIO_GPU=m
CONFIG_DRM_VIRTIO_GPU_KMS=y
CONFIG_DRM_VKMS=m
```

### Integrity check

The [file table above](#文件与完整性校验) lists the SHA-256 of each artifact. From the repository root, fetch the modules disk with Git LFS and verify both files against [SHA256SUMS](SHA256SUMS):

```bash
git lfs pull --include="prebuilts/kernel/*.vhdx"
(cd prebuilts/kernel && sha256sum --check SHA256SUMS)
```
