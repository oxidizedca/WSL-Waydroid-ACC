# KernelSU：手动部署到 WSL2 / Waydroid

[English](#english) · [模块概览](../../docs/misc/KERNELSU.md) · [源码与编译](../../misc/kernelsu/README.md)

本目录提供 **KernelSU 本体**。Waydroid 与 WSL 共用内核：WSL 宿主侧安装配对的 `kernelsu.ko`、加载器与 systemd 服务；Android 容器侧安装签名 Manager 与同一 APK 中携带的 x86_64 `ksud`。

> [!IMPORTANT]
> 独立运行此部署器。部署保留容器的开机启动策略、现有模块和授权配置；服务重启由操作者安排。

## 输入与适用范围

使用此预编译包时，同时核对内核版本与 GNU build ID：

| 项目 | 固定版本 / 标识 |
|---|---|
| x86_64 WSL 内核 | `7.2.8-microsoft-standard-WSL2`（GNU build ID：`4a651bdb165639475fb3f55930a2fe856feec47e`） |
| KernelSU 源码提交 | `4e752f941797dfe203788d618e026abf5a1088b5` |
| Manager / 驱动版本码 | `32713` |

## 准备与只读检查

从仓库根目录执行以下命令。离线部署时可直接复制整个本目录，在目标 WSL 的副本中从 `s=./deploy.py` 开始；不需要源码树、内核编译目录或 ACC 安装包。

```bash
git lfs pull --include="prebuilts/kernelsu/release/*"
cd prebuilts/kernelsu
s=./deploy.py
python3 "$s" verify-files   # 仅校验相邻 release/ 的五项文件和 APK 内的 x86_64 ksud
sudo python3 "$s" check     # 只读检查当前内核和 Waydroid 宿主配置
```

`release/` 包含内核模块、Manager APK、加载器、systemd 单元、seccomp 配置和校验清单；`licenses/` 保存上游许可证。[modules/](modules/) 下的附加模块是独立 ZIP，不由本体部署器安装。

## 安装与验收

```bash
sudo python3 "$s" install-host
# 确认 Android 已启动且包管理服务可用后：
sudo python3 "$s" install-android
# 保存应用进度并完整重启 Waydroid（例如在本项目环境中）：
sudo waydroid-acc-start
# Android 启动完成后执行验收：
sudo python3 "$s" verify
```

### 各阶段行为与边界

- **宿主阶段（`install-host`）**：
  - 将 `kernelsu.ko` 与 `modloader` 安装到 `/usr/local/lib/waydroid-kernelsu/`，安装 `waydroid-kernelsu.service`，并同步两份 Waydroid `seccomp` 配置（按校验值识别原版或已部署策略，遇到其他版本时停止）。
  - 服务由 `waydroid-container.service` 拉起并早于容器启动，不使用 `enable --now`，不改变容器原有的开机自启状态。
  - 若磁盘上是自己重编的其他版本模块，需核对身份后向 `check` / `install-host` 显式传入 `--previous-ko-sha256 <旧摘要>`。
- **Android 阶段（`install-android`）**：
  - 在临时目录核验 `ksud` 并运行其 `install`，随后安装签名 Manager APK；包管理服务不可用时停止，恢复后可重新执行。
  - 遇到未知 Manager 或未知 `ksud` 会停止；若检测到已存在的受认可维护版守护程序（例如 `zygisk-coldfix` 的修复版 `ksud`）则原样保留。
- **验收阶段（`verify`）**：
  - 依次检查宿主文件、服务 active/enable 状态、内核模块加载、Android 安装文件与 `ksud debug version` 报告的驱动版本。
  - 若替换过已加载的 `kernelsu.ko`，仅重启 Waydroid 容器**无法**卸载旧宿主模块——请保存进度并**手动重启 WSL**后再验收内存中的模块 build ID。

## 备份与恢复边界

- 写入前会在 `/var/backups/waydroid-kernelsu/{host-,android-}*` 生成 root 私有备份并打印路径。宿主备份按原绝对路径保存被替换文件，用 `absent-before` 记录首次新增文件、用 `unit-before` 记录原服务启用状态；Android 阶段记录原 Manager/守护程序状态并在存在 `/data/adb` 时完整归档（包含模块与授权数据，请妥善保管）。相同文件重复安装会自动跳过。
- 宿主与 Android 阶段分别按文件备份。恢复时先保存进度，对照对应批次备份还原被替换文件、仅删除该批次新增项并 `systemctl daemon-reload`；Android 侧仅在原本不存在 Manager 时卸载，还原 `/data/adb` 前须先停止容器。
- **不要在线强制卸载内核模块**：恢复磁盘文件与 systemd 单元后，在方便时从 Windows 关闭并重启 WSL，再重新验收。
---

<a id="english"></a>

# KernelSU: manual WSL2 / Waydroid deployment

[Overview](../../docs/misc/KERNELSU.md#english) · [Building from source](../../misc/kernelsu/README.md#english)

This directory supplies **KernelSU itself**. Waydroid shares the WSL2 kernel: the host receives `kernelsu.ko`, `modloader` and a systemd unit, while the container receives the signed Manager APK and its embedded x86_64 `ksud`.

> [!IMPORTANT]
> Run this installer separately. It preserves the container boot policy, installed modules and permissions; the operator chooses when to restart services.

## Inputs and supported scope

Match both the kernel release and its GNU build ID to the table below:

| Item | Pinned value |
|---|---|
| x86_64 WSL kernel | `7.2.8-microsoft-standard-WSL2` (GNU build ID `4a651bdb165639475fb3f55930a2fe856feec47e`) |
| KernelSU revision | `4e752f941797dfe203788d618e026abf5a1088b5` |
| Manager / driver code | `32713` |

## Prepare and check

From the checkout root:

```bash
git lfs pull --include="prebuilts/kernelsu/release/*"
cd prebuilts/kernelsu
s=./deploy.py
python3 "$s" verify-files   # Verify the five payload files and embedded x86_64 ksud offline
sudo python3 "$s" check     # Read-only check against the target kernel and Waydroid host
```

For offline deployment copy this whole directory and start with `s=./deploy.py` inside the copy. No source checkout, kernel build tree or ACC package is needed. The installer reads the adjacent `release/` (module, APK, loader, systemd unit, seccomp profile and checksum manifest). Upstream licenses are in `licenses/`. Optional [module ZIPs](modules/) are installed separately.

## Install, verify and backups

```bash
sudo python3 "$s" install-host
sudo python3 "$s" install-android   # requires running Android + Package Manager
sudo waydroid-acc-start             # save app state and restart Waydroid
sudo python3 "$s" verify
```

- **`install-host`**: Stages `kernelsu.ko`, `modloader`, `waydroid-kernelsu.service` and the two matching Waydroid `seccomp` profiles (refusing unknown policies). Pass `--previous-ko-sha256` to `check` / `install-host` if replacing a previously installed custom module build.
- **`install-android`**: Requires a live Package Manager; installs the verified daemon and signed Manager while preserving a recognized locally maintained daemon.
- **`verify` & reload rule**: Checks host files, systemd state, loaded module build ID, installed APK/daemon and `ksud debug version`. Replacing a live kernel module requires restarting **WSL** (restarting only the container will not unload the old `.ko`).
- **Backups & restore**: Root-private backups under `/var/backups/waydroid-kernelsu/{host-,android-}*` record replaced paths, `absent-before`, `unit-before`, Manager/daemon state and any existing `/data/adb`. Restore only that batch’s files and unit enablement, reload systemd, uninstall the Manager only if newly added, stop the container before restoring `/data/adb`, and restart WSL rather than forcing module unload.
