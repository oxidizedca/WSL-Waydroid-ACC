# WSL2 内核与模块盘

[English](#english)

本目录提供配套的 x86-64 WSL2 内核和模块盘，内核版本为 `7.2.8-microsoft-standard-WSL2`。在 Windows 的 `.wslconfig` 中，`[wsl2]` 下的 `kernel` 指向内核文件，`kernelModules` 指向同一构建的 VHDX 模块盘。

## 构建来源

- **WSL2 移植项目**：[ZoeHao2026/wsl-kernel-7.2.8](https://github.com/ZoeHao2026/wsl-kernel-7.2.8)。构建对应的标签为 `wsl-kernel-3`，checkout 为 [`53bb4a4b310111d020155333d1a378cbc80af869`](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/tree/53bb4a4b310111d020155333d1a378cbc80af869)。
- **Linux 源码**：[Linux 7.2.8 源码包](https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.2.8.tar.xz)，配合上述 checkout 的 WSL2 补丁。相较于移植项目的默认配置，本构建将 Android Binder 和 binderfs 编入内核（`CONFIG_ANDROID_BINDER_IPC=y`、`CONFIG_ANDROID_BINDERFS=y`），将 VKMS 编为模块（`CONFIG_DRM_VKMS=m`）。
- **内核 GNU Build ID**：`4a651bdb165639475fb3f55930a2fe856feec47e`。

## 文件与完整性校验

| 文件 | 用途 | SHA-256 |
| --- | --- | --- |
| `kernel-7.2.8-WSL2` | WSL2 启动内核（bzImage） | `bcade66e0d134a0e9e980dc121855b4757e4cda9fed4820045f6986fc679dbf7` |
| `kernel-modules-7.2.8-WSL2.vhdx` | 与该内核匹配的模块盘 | `57b27abe1fb673cdac6e6772fc1e10acf9066ec39a94dbccf38b56052aaa8452` |

从仓库根目录执行以下命令。第一步通过 Git LFS 取回模块盘，第二步用本目录的 [SHA256SUMS](SHA256SUMS) 校验两个文件：

```bash
git lfs pull --include="prebuilts/kernel/*.vhdx"
(cd prebuilts/kernel && sha256sum --check SHA256SUMS)
```

## English

This directory contains a matching x86-64 WSL2 kernel and modules disk for kernel release `7.2.8-microsoft-standard-WSL2`. In the `[wsl2]` section of the Windows `.wslconfig`, set `kernel` to the bzImage and `kernelModules` to the VHDX from the same build.

### Build source

- **WSL2 port:** [ZoeHao2026/wsl-kernel-7.2.8](https://github.com/ZoeHao2026/wsl-kernel-7.2.8), tag `wsl-kernel-3`, checkout [`53bb4a4b310111d020155333d1a378cbc80af869`](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/tree/53bb4a4b310111d020155333d1a378cbc80af869).
- **Linux source:** [Linux 7.2.8 source archive](https://cdn.kernel.org/pub/linux/kernel/v7.x/linux-7.2.8.tar.xz), with the WSL2 patches from that checkout. Compared with the port's default configuration, this build enables Android Binder and binderfs in the kernel (`CONFIG_ANDROID_BINDER_IPC=y`, `CONFIG_ANDROID_BINDERFS=y`) and builds VKMS as a module (`CONFIG_DRM_VKMS=m`).
- **Kernel GNU Build ID:** `4a651bdb165639475fb3f55930a2fe856feec47e`.

### Integrity check

The [file table above](#文件与完整性校验) lists the SHA-256 of each artifact. From the repository root, fetch the modules disk with Git LFS and verify both files against [SHA256SUMS](SHA256SUMS):

```bash
git lfs pull --include="prebuilts/kernel/*.vhdx"
(cd prebuilts/kernel && sha256sum --check SHA256SUMS)
```
