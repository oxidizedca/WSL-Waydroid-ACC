# 预构建产物 / Prebuilts

| 目录 / Directory | 内容 / Contents | 使用方式 / Usage |
| --- | --- | --- |
| [kernel/](kernel/README.md) | x86-64 WSL2 内核与配套模块盘。 / x86-64 WSL2 kernel and matching modules disk. | [构建来源与 SHA-256 / Build source and checksums](kernel/README.md) |
| [acc/waydroid-x86_64-qpr2/](acc/waydroid-x86_64-qpr2/) | 与目标环境匹配的 SurfaceFlinger、libgui、私有 HWUI 和宿主 EGL/Gallium；详见[逐文件清单](acc/waydroid-x86_64-qpr2/files.sha256)。 / Three Android platform binaries and the host EGL/Gallium pair. | [ACC 构建脚本](../scripts/build.sh)校验并解包到构建产物目录。 / The ACC build verifies and extracts these files into its output tree. |
| [digitails/](digitails/) | Digitalis ARM64 转译层预编译包及 SHA-256。 / Digitalis ARM64 translation archive and checksum. | [独立部署 / Installation](digitails/README.md) |
| [kernelsu/](kernelsu/) | KernelSU 本体：内核模块、签名 Manager、加载器和宿主配置。 / Kernel module, signed Manager, host loader and configuration. | [独立部署 / Installation](kernelsu/README.md) |
| [kernelsu/modules/](kernelsu/modules/) | SF 按需着色器 KernelSU 模块 ZIP 及 SHA-256。 / On-demand SF shader module ZIP and checksum. | [目标镜像与安装 / Compatibility and installation](../misc/modules/sf-demand-shaders/README.md) |

克隆后用 `git lfs pull` 取回大归档。每个子目录的 `SHA256SUMS` 校验同目录下的包。下载编译工具的清单另见 [toolchains/source.txt](../toolchains/source.txt)。

After cloning, run `git lfs pull` for the large archives. Verify each package against the adjacent `SHA256SUMS`. Build-tool downloads are listed separately in [toolchains/source.txt](../toolchains/source.txt).
