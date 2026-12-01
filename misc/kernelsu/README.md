# KernelSU 源码与内核模块编译

[预编译部署说明](../../prebuilts/kernelsu/README.md) · [English](#english)

`kernel-su/KernelSU.tar.gz` 为上游提交 `4e752f941797dfe203788d618e026abf5a1088b5` 的源码，原始许可证见 [licenses/](kernel-su/licenses/)。[补丁](kernel-su/patches/) 分别适配外部 Kbuild 构建和 ksud 的容器 cgroup 处理。目标是 x86_64 WSL 内核 `7.2.8-microsoft-standard-WSL2`，GNU build ID 必须为 `4a651bdb165639475fb3f55930a2fe856feec47e`。

- **源码与补丁管理**：本地修改保存在 `kernel-su/patches/` 中（先校验源码包，再解压到临时 Linux 目录并按序 `git apply`），不在仓库内展开源码。若克隆时归档是 LFS 指针，请先运行 `git lfs pull`。此流程输出内核模块；Manager APK 和用户态守护程序见[部署包](../../prebuilts/kernelsu/README.md)。
- **`KDIR` 要求**：`KDIR` 必须指向**用于编译目标 WSL 内核的构建目录**（如使用 `O=...` 分目录编译则指向输出目录）。目录下须有 `vmlinux`、`Module.symvers` 和 `include/config/kernel.release`，且内核版本与 GNU build ID 必须与上述标识一致。若 `/lib/modules/<目标内核版本>/build` 已指向该目录，可省略 `KDIR`。

```bash
KDIR="<目标 WSL 内核构建目录的绝对路径>" \
  bash misc/kernelsu/build-module.sh reference
```

- `reference`（默认）：沿用发布配置，允许未导出符号的 modpost 警告；`strict` 不放宽 modpost，失败即中止发布。
- 脚本校验版本与 build ID 后在临时目录编译，校验模块名与 `vermagic`，仅更新 `prebuilts/kernelsu/release/kernelsu.ko` 和 `prebuilts/kernelsu/release/SHA256SUMS`（`SHA256SUMS` 为本地构建完整性校验，非数字签名）。**编译过程不安装、不加载模块。**
---

<a id="english"></a>

# KernelSU source and kernel module build

[Prebuilt deployment](../../prebuilts/kernelsu/README.md#english)

The [source archive](kernel-su/KernelSU.tar.gz) is pinned to upstream revision `4e752f941797dfe203788d618e026abf5a1088b5`; see the [upstream licenses](kernel-su/licenses/) and [local patches](kernel-su/patches/). The supported target is x86_64 WSL kernel `7.2.8-microsoft-standard-WSL2` with GNU build ID `4a651bdb165639475fb3f55930a2fe856feec47e`.

- **Vendor patches**: Unmodified sources stay in `kernel-su/KernelSU.tar.gz` (Git LFS; run `git lfs pull` if needed) with numbered patches in `kernel-su/patches/` (Kbuild and `ksud` container cgroup handling). Rebuilding `.ko` never rebuilds or replaces `ksud` inside `manager.apk`.
- **`KDIR` requirements**: Point `KDIR` to the **built output directory** of the target WSL kernel (`O=...` directory if built out-of-tree) containing `vmlinux`, `Module.symvers` and `include/config/kernel.release` (plus matching toolchain, `modinfo` and `readelf`). Omit `KDIR` if `/lib/modules/<target-release>/build` already points there.

```bash
KDIR="<absolute path to the target WSL kernel build directory>" \
  bash misc/kernelsu/build-module.sh reference
```

- `reference` (default) allows the original modpost warnings; `strict` aborts publishing on modpost failures. The builder checks kernel release and build ID, verifies module name/`vermagic`, and updates only `prebuilts/kernelsu/release/kernelsu.ko` and `prebuilts/kernelsu/release/SHA256SUMS` without installing or loading anything.
