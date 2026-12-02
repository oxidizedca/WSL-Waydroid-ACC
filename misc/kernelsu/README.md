# KernelSU 源码与内核模块编译

[预编译部署说明](../../prebuilts/kernelsu/README.md) · [English](#english)

`kernel-su/KernelSU.tar.gz` 为上游提交 `4e752f941797dfe203788d618e026abf5a1088b5` 的源码，原始许可证见 [licenses/](kernel-su/licenses/)。[补丁](kernel-su/patches/) 分别适配外部 Kbuild 构建和 ksud 的容器 cgroup 处理。编译目标由 `KDIR` 决定，可在切换到新内核之前编译。

- **源码与补丁管理**：本地修改保存在 `kernel-su/patches/` 中（先校验源码包，再解压到临时 Linux 目录并按序 `git apply`），不在仓库内展开源码。若克隆时归档是 LFS 指针，请先运行 `git lfs pull`。此流程输出内核模块；Manager APK 和用户态守护程序见[部署包](../../prebuilts/kernelsu/README.md)。
- **`KDIR` 要求**：`KDIR` 必须指向**用于编译目标 WSL 内核的构建目录**（如使用 `O=...` 分目录编译则指向输出目录）。脚本读取构建树的 `include/config/auto.conf`、`include/config/kernel.release`、`Module.symvers` 和 `vmlinux`。目标须开启 `CONFIG_X86_64`、`CONFIG_MODULES`、`CONFIG_KPROBES`、`CONFIG_KALLSYMS`，ext4 可内建或为模块。省略 `KDIR` 时使用 `/lib/modules/$(uname -r)/build`。

```bash
# 使用当前内核的默认构建树
bash misc/kernelsu/build-module.sh strict

# 或者仅为这次构建指定其他内核树
KDIR="/path/to/kernel-build" bash misc/kernelsu/build-module.sh strict
```

- `strict`（默认）：未解析的外部符号会使 modpost 失败。`permissive`：对所选目标内核设置 `KBUILD_MODPOST_WARN=1`，把未解析符号作为警告报告并继续生成模块。两种模式都检查目标配置、编译结果、模块名、`vermagic` 和校验值。
- 在上述命令中把 `strict` 换成 `permissive` 即可宽容构建，包括重建 7.2.8 参考模块。构建模式记录在 `kernel-target.json` 的 `modpost_mode` 字段中。生成了模块不等于该内核能加载它。
- 成功后核对模块名和 `vermagic`，将 `kernelsu.ko`、记录目标架构、版本、GNU build ID 和模块摘要的 `kernel-target.json`，以及 `SHA256SUMS` 写入 `prebuilts/kernelsu/release/`。编译不会安装或加载模块。

---

<a id="english"></a>

# KernelSU source and kernel module build

[Prebuilt deployment](../../prebuilts/kernelsu/README.md#english)

The [source archive](kernel-su/KernelSU.tar.gz) is pinned to upstream revision `4e752f941797dfe203788d618e026abf5a1088b5`; see the [upstream licenses](kernel-su/licenses/) and [local patches](kernel-su/patches/). Set `KDIR` to select a target x86_64 WSL build, even before booting it.

- **Vendor patches**: Unmodified sources stay in `kernel-su/KernelSU.tar.gz` (Git LFS; run `git lfs pull` if needed) with numbered patches in `kernel-su/patches/` (Kbuild and `ksud` container cgroup handling). Rebuilding `.ko` never rebuilds or replaces `ksud` inside `manager.apk`.
- **`KDIR` requirements**: Point `KDIR` to the **built output directory** of the target WSL kernel (`O=...` directory if built out-of-tree) containing `include/config/auto.conf`, `vmlinux`, `Module.symvers` and `include/config/kernel.release` (plus matching toolchain, `modinfo` and `readelf`). The default is `/lib/modules/$(uname -r)/build`. Enable X86_64, MODULES, KPROBES and KALLSYMS; EXT4_FS may be built in or modular.

```bash
# Use the running kernel’s default build tree
bash misc/kernelsu/build-module.sh strict

# Or select a different build tree for this invocation only
KDIR="/path/to/kernel-build" bash misc/kernelsu/build-module.sh strict
```

- `strict` (default) fails modpost on unresolved external symbols. `permissive` sets `KBUILD_MODPOST_WARN=1` for the selected target so unresolved symbols are reported as warnings and module generation continues. Both modes check the target configuration, compiler result, module name, `vermagic` and checksums.
- Replace `strict` with `permissive` in the command above to use this policy, including when rebuilding the 7.2.8 reference module. The builder records `modpost_mode` in `kernel-target.json`. A successful build does not verify that the target kernel can load it.
- On success, the builder checks the module name and `vermagic` and publishes `kernelsu.ko`, `kernel-target.json` (architecture, kernel release, GNU build ID and module digest), and `SHA256SUMS` in `prebuilts/kernelsu/release/`. It does not install or load the module.
