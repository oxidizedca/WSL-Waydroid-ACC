# KernelSU：手动部署到 WSL2 / Waydroid

[English](#english) · [模块概览](../../docs/misc/KERNELSU.md) · [源码与编译](../../misc/kernelsu/README.md)

本目录提供 **KernelSU 本体**。Waydroid 与 WSL 共用内核：WSL 宿主侧安装配对的 `kernelsu.ko`、加载器与 systemd 服务；Android 容器侧安装签名 Manager 与同一 APK 中携带的 x86_64 `ksud`。

> [!IMPORTANT]
> 独立运行此部署器。部署保留容器的开机启动策略、现有模块和授权配置；服务重启由操作者安排。

## 输入与适用范围

运行 `python3 prebuilts/kernelsu/deploy.py verify-files` 校验离线包。匹配宿主内核时，以本包生成的目标记录为准：

| 项目 | 固定版本 / 标识 |
|---|---|
| x86_64 WSL 内核 | [目标记录](release/kernel-target.json)中的 `release` 和 `build_id` |
| KernelSU 源码提交 | `4e752f941797dfe203788d618e026abf5a1088b5` |
| Manager / 驱动版本码 | `32713` |

自行重编模块时，构建脚本会同步更新目标记录。安装器核对模块摘要、目标版本和运行内核的 GNU build ID。`--loader auto` 在所有目标内核上默认选择配套的 `modloader`。若无法加载，可尝试系统的 `insmod`。不带参数时，沿用当前目标版本已安装且与模板匹配的服务；首次安装按 `auto` 选择。加载器选择与编译时的 `permissive` 独立。

## 准备与只读检查

从仓库根目录执行以下命令。离线部署时可直接复制整个本目录，在副本内运行 `python3 ./deploy.py verify-files`；下文命令中的 `prebuilts/kernelsu/deploy.py` 相应改为 `./deploy.py`；不需要源码树、内核编译目录或 ACC 安装包。

```bash
git lfs pull --include="prebuilts/kernelsu/release/*"
python3 prebuilts/kernelsu/deploy.py verify-files   # 离线校验发布文件、内核目标记录和 APK 内的 x86_64 ksud
sudo python3 prebuilts/kernelsu/deploy.py check     # 只读检查当前内核和 Waydroid 宿主配置
```

`release/` 包含内核模块、Manager APK、加载器、systemd 单元、seccomp 配置和校验清单；`licenses/` 保存上游许可证。[modules/](modules/) 下的附加模块是独立 ZIP，不由本体部署器安装。

## 安装与验收

写入操作需要 `sudo`。脚本先预览修改范围；在 `Continue? [y/N]` 输入 `y` 或 `yes` 后才开始。终端实时显示输出和错误，结束时打印结果、退出码和脚本旁的 `deploy-*.log` 路径。权限不足、取消或只读检查均不创建部署日志。

```bash
sudo python3 prebuilts/kernelsu/deploy.py install-host
# 确认 Android 已启动且包管理服务可用后：
sudo python3 prebuilts/kernelsu/deploy.py install-android
# 保存应用进度并完整重启 Waydroid（例如在本项目环境中）：
sudo waydroid-acc-start
# Android 启动完成后执行验收：
sudo python3 prebuilts/kernelsu/deploy.py verify
```

### 各阶段行为与边界

若默认加载器无法加载模块，可先预览切换到 `insmod` 的改动，再写入宿主服务（无需重新编译或安装 Android 组件）：

```bash
sudo python3 prebuilts/kernelsu/deploy.py check --loader insmod
sudo python3 prebuilts/kernelsu/deploy.py install-host --loader insmod
```

若模块尚未加载，可执行 `sudo systemctl start waydroid-kernelsu.service` 单独测试，再用 `journalctl -b -u waydroid-kernelsu.service` 查看输出。若已加载，服务会跳过加载；此时不能用它验证另一种加载器。换回目标默认值用 `install-host --loader auto`。选择加载器不会改变模块与运行内核的匹配检查，也不会自动重试另一种加载器。

- **宿主阶段（`install-host`）**：
  - 将 `kernelsu.ko` 与 `modloader` 安装到 `/var/lib/waydroid-acc/runtime/kernelsu/`，安装 `waydroid-kernelsu.service`，并同步两份 Waydroid `seccomp` 配置（按校验值识别原版或已部署策略，遇到其他版本时停止）。
  - 服务由 `waydroid-container.service` 拉起并早于容器启动，不使用 `enable --now`，不改变容器原有的开机自启状态。
  - 若磁盘上是自己重编的其他版本模块，需核对身份后向 `check` / `install-host` 显式传入 `--previous-ko-sha256 <旧摘要>`。
- **Android 阶段（`install-android`）**：
  - 在临时目录核验 `ksud` 并运行其 `install`，随后安装签名 Manager APK；包管理服务不可用时停止，恢复后可重新执行。
  - 遇到未知 Manager 或未知 `ksud` 会停止；若检测到已存在的受认可维护版守护程序（例如 `zygisk-coldfix` 的修复版 `ksud`）则原样保留。
- **验收阶段（`verify`）**：
  - 依次检查宿主文件、服务 active/enable 状态、内核模块加载、Android 安装文件与 `ksud debug version` 报告的驱动版本。
  - 若替换过已加载的 `kernelsu.ko`，仅重启 Waydroid 容器**无法**卸载旧宿主模块——请保存进度并**手动重启 WSL**后再验收内存中的模块 build ID。

## 备份与恢复边界

- 写入前会在 `/var/lib/waydroid-acc/backups/kernelsu/{host-,android-}*` 生成 root 私有备份并打印路径。宿主备份按原绝对路径保存被替换文件，用 `absent-before` 记录首次新增文件、用 `unit-before` 记录原服务启用状态；Android 阶段记录原 Manager/守护程序状态并在存在 `/data/adb` 时完整归档（包含模块与授权数据，请妥善保管）。相同文件重复安装会自动跳过。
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

Run `python3 prebuilts/kernelsu/deploy.py verify-files` to check the offline package. Match the host kernel to the target record shipped with this module:

| Item | Pinned value |
|---|---|
| x86_64 WSL kernel | `release` and `build_id` in the [kernel target record](release/kernel-target.json) |
| KernelSU revision | `4e752f941797dfe203788d618e026abf5a1088b5` |
| Manager / driver code | `32713` |

A local module build updates the same target record. The installer checks the module digest, target release and running kernel build ID. `--loader auto` selects the bundled `modloader` for all targets. If it cannot load the module, try the system loader, `insmod`. Omitting the option keeps a recognized installed unit for the target release, or uses the automatic choice on first install. Loader selection is independent of the build-time `permissive` mode.

## Prepare and check

From the checkout root:

```bash
git lfs pull --include="prebuilts/kernelsu/release/*"
python3 prebuilts/kernelsu/deploy.py verify-files   # Verify the payload files and kernel target record and embedded x86_64 ksud offline
sudo python3 prebuilts/kernelsu/deploy.py check     # Read-only check against the target kernel and Waydroid host
```

For offline deployment copy this whole directory. Inside the copy, run `python3 ./deploy.py verify-files` and use `./deploy.py` in place of `prebuilts/kernelsu/deploy.py` below. No source checkout, kernel build tree or ACC package is needed. The installer reads the adjacent `release/` (module, APK, loader, systemd unit, seccomp profile and checksum manifest). Upstream licenses are in `licenses/`. Optional [module ZIPs](modules/) are installed separately.

## Install, verify and backups

Write operations require `sudo`. After the preview, enter `y` or `yes` at `Continue? [y/N]`. Output and errors stay visible in the terminal; the final line identifies the `deploy-*.log` beside the installer, following the result and exit code. No deployment log is created for a missing privilege, a cancelled run or a read-only check.

```bash
sudo python3 prebuilts/kernelsu/deploy.py install-host
sudo python3 prebuilts/kernelsu/deploy.py install-android   # requires running Android + Package Manager
sudo waydroid-acc-start             # save app state and restart Waydroid
sudo python3 prebuilts/kernelsu/deploy.py verify
```

If the default loader fails, preview the switch to `insmod` with `check --loader insmod`, then stage with `install-host --loader insmod`. When the module is not loaded, run `sudo systemctl start waydroid-kernelsu.service` and inspect `journalctl -b -u waydroid-kernelsu.service`. The unit skips loading an already resident module. Use `install-host --loader auto` to restore the target default. There is no automatic retry with a different loader.

- **`install-host`**: Stages `kernelsu.ko`, `modloader`, `waydroid-kernelsu.service` and the two matching Waydroid `seccomp` profiles (refusing unknown policies). Pass `--previous-ko-sha256` to `check` / `install-host` if replacing a previously installed custom module build.
- **`install-android`**: Requires a live Package Manager; installs the verified daemon and signed Manager while preserving a recognized locally maintained daemon.
- **`verify` & reload rule**: Checks host files, systemd state, loaded module build ID, installed APK/daemon and `ksud debug version`. Replacing a live kernel module requires restarting **WSL** (restarting only the container will not unload the old `.ko`).
- **Backups & restore**: Root-private backups under `/var/lib/waydroid-acc/backups/kernelsu/{host-,android-}*` record replaced paths, `absent-before`, `unit-before`, Manager/daemon state and any existing `/data/adb`. Restore only that batch’s files and unit enablement, reload systemd, uninstall the Manager only if newly added, stop the container before restoring `/data/adb`, and restart WSL rather than forcing module unload.
