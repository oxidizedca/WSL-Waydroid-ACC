# KernelSU：WSL 内核与容器部署

[模块地图](../README.md) · [English](#english) · [编译说明](../../misc/kernelsu/README.md) · [部署说明](../../prebuilts/kernelsu/README.md)

## 上游基准

基于 KernelSU `4e752f94`。随附模块的目标内核见[构建目标记录](../../prebuilts/kernelsu/release/kernel-target.json)；源码构建通过 `KDIR` 选择目标 x86_64 内核。部署时核对该模块记录的内核版本与 GNU build ID。

## 修改原因

Waydroid 容器与 WSL2 宿主共用同一个 Linux 内核，因此**无法通过修改 Android `boot.img` 来接入 KernelSU**，必须在 WSL 宿主侧加载匹配运行内核 ABI 的 `kernelsu.ko`，并在 Android 容器内部署配套的 Manager 与 `ksud` 守护程序。

## 修改内容

- **源码补丁（[numbered patches](../../misc/kernelsu/kernel-su/patches/)）**：
  1. 适配外部 Kbuild 以独立构建 `kernelsu.ko`。
  2. 为 `ksud` 增加 Waydroid 容器 cgroup v2 适配（在内部 cgroup 写入 `cgroup.procs` 返回 `EBUSY` 时回退到叶子 cgroup）。
- **分离构建与发布**：内核模块编译脚本依据指定内核构建目录生成 `kernelsu.ko` 到 `prebuilts/kernelsu/release/`；`ko` 与 Android 用户态分别构建。
- **手动分阶段部署**：部署工具读取 `prebuilts/kernelsu/release/`，在 WSL 侧安装内核模块加载器与 `waydroid-kernelsu.service`，在容器侧安装经过校验的签名 Manager 与 `ksud`。
- **可选冷启动修复**：针对 Zygisk Next 在冷启动时因 cgroup v2 规则被杀的问题，[Zygisk Next 冷启动修复](../../misc/zygisk-coldfix/README.md)提供了独立的修复版 `ksud` 与容器启动前同步钩子。

## 仍然存在的问题

- 即使 `uname -r` 版本字符串完全相同，不同次编译的内核仍可能拥有不同的 GNU Build ID 或模块 ABI；所有安装输入必须与实际运行内核及容器布局精确匹配。

## 后续改进方向

为新版本内核构建配套 `kernelsu.ko` 时，先核对内核 Build ID、Manager 与驱动版本码，再分别冷启动验证启用和禁用两种状态。

---

<a id="english"></a>

# KernelSU in the WSL kernel and container

[Module map](../README.md#english) · [Build](../../misc/kernelsu/README.md#english) · [Installation](../../prebuilts/kernelsu/README.md#english)

## Upstream baseline

Based on KernelSU `4e752f94`. The shipped module targets the kernel identified in the [build record](../../prebuilts/kernelsu/release/kernel-target.json); source builds select their x86_64 kernel with `KDIR`. Deployment checks the kernel release and GNU build ID recorded for the module.

## Why change it?

Waydroid shares the WSL kernel rather than booting an Android `boot.img`. Consequently, the `kernelsu.ko` module must match the running WSL kernel ABI, while the container receives the paired Manager and `ksud`.

## What changed?

- **Numbered patches ([patches](../../misc/kernelsu/kernel-su/patches/))**:
  1. Adapts external Kbuild for building `kernelsu.ko` out-of-tree.
  2. Adapts `ksud` for Waydroid’s cgroup v2 layout (falling back to a leaf cgroup when `EBUSY` occurs).
- **Separate builds**: The module build script compiles `kernelsu.ko` against the supplied kernel build directory into `prebuilts/kernelsu/release/`, separately from the Android userspace APK/daemon.
- **Staged manual deployment**: The deployer installs the host loader and systemd service from `prebuilts/kernelsu/release/`, and installs the verified signed Manager and `ksud` inside the container.
- **Optional cold-boot fix**: For Zygisk Next daemon survival across cold boots under cgroup v2, see the standalone [Zygisk Next cold-boot fix](../../misc/zygisk-coldfix/README.md).

## Remaining limitations

- Kernels sharing the same `uname -r` can still differ in GNU build ID or module ABI; release artifacts must match the running kernel and container layout.

## Next steps

When building for a new kernel, verify build ID and Manager/driver versions, then cold-boot test both enabled and disabled configurations.
