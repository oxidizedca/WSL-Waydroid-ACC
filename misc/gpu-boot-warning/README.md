# Android 开机 GPU 告警：手动修正 `services.jar`

[模块概览](../../docs/misc/GPU-BOOT-WARNING.md) · [English](#english)

## 修改位置与适用范围

- **误报原因**：在目标 LineageOS 23.2 / Android 16 镜像中，`system_server` 的 `WayDroidService.onBootPhase(1000)` 根据驱动入口名判断是否弹窗告警软件渲染。由于硬件 GPU 后端沿用了 `ro.hardware.egl=angle` 和 `ro.hardware.vulkan=pastel`，会导致正常工作时仍然误报。
- **二进制修补方法**：[生成器](make_services_jar.py)在 `classes3.dex` 中定位唯一的 `pastel\0` 字符串并等长替换为 `paste1\0`，保持 DEX 内部偏移不变，同时重算 DEX SHA-1、Adler-32 与 ZIP 条目 CRC。
- **影响边界**：仅修正该条属性误判，不影响集成工具和 DMA heap 两项独立检查；GPU 是否实际工作仍应以 RenderEngine 与渲染设备为准。

文件身份按整个 JAR 的 SHA-256 严格核对（即便 Android 版本号相同，不同构建的 JAR 也可能不同）：

| 文件 | SHA-256 |
|---|---|
| 镜像原件 | `8c5b2d79045de041cde92f83d9949c15a4e7553216aa974f36e273c2da0711d2` |
| 生成结果 | `f1f8131ffa032e15eb8195ba3d5205d8f210b2e3f1de068aaa6c571f1faa465c` |

## 核验、安装与恢复

写入操作需要 `sudo`。脚本先预览修改范围；在 `Continue? [y/N]` 输入 `y` 或 `yes` 后才开始。终端实时显示输出和错误，结束时打印结果、退出码和脚本旁的 `deploy-*.log` 路径。权限不足、取消或只读检查均不创建部署日志。 单独复制此目录时，把 `scripts/deploy-audit.py` 一起复制到部署脚本旁。

从 **WSL 中的仓库根目录**执行下列命令之一。[部署脚本](deploy.sh)需要 `root` 权限以 EROFS loop 只读挂载 `/var/lib/waydroid/images/system.img`；安装和恢复要求已配置 Waydroid-ACC 的启动命令及可写 overlay。

> [!WARNING]
> **安装或恢复前请先保存应用进度**：当需要替换文件时，脚本会重启 Waydroid 容器。

| 目的 | 命令 | 行为说明 |
|---|---|---|
| 核验镜像 | `sudo bash misc/gpu-boot-warning/deploy.sh verify` | 在临时目录生成并核对上述两个摘要，不修改容器与 overlay |
| 手动安装 | `sudo bash misc/gpu-boot-warning/deploy.sh install` | 在 Waydroid 运行时读取生效 JAR，校验并备份后写入修正版 |
| 恢复镜像原件 | `sudo bash misc/gpu-boot-warning/deploy.sh restore` | 从只读 `system.img` 提取原版写回 `overlay_rw`（若启动失败但可写层保留可识别 JAR，也可离线恢复） |
| 仅生成文件 | `python3 misc/gpu-boot-warning/make_services_jar.py "/path/to/stock.jar" "/path/to/patched.jar"` | 无需 `root` 或运行容器，校验输入输出摘要后生成新文件 |

### 脚本内部安全检查流程

1. 获取部署锁与启动锁；若当前生效文件已是目标版本则直接跳过，遇到未知 SHA-256 则拒绝修改。
2. 替换前先将生效 JAR 备份至 `/var/lib/waydroid-acc/backups/gpu-boot-warning/services.XXXXXXXX/before.jar`（实际路径以脚本输出为准）。
3. 停止容器并确认根文件系统 overlay 已卸载后，在 `overlay_rw/system/system/framework/` 内执行原子替换。
4. 重启后同时检查 `sys.boot_completed` 与容器内 `/system/framework/services.jar` 摘要。

> [!TIP]
> 升级系统镜像前请先运行 `restore` 恢复原版，避免可写层中的旧 `services.jar` 遮蔽新镜像的框架文件。

---

<a id="english"></a>

# Manual GPU boot-warning correction (`services.jar`)

[Module overview](../../docs/misc/GPU-BOOT-WARNING.md#english)

## Target and scope

- **Cause**: On the target Android 16 / LineageOS 23.2 image, `WayDroidService.onBootPhase(1000)` treats `ro.hardware.egl=angle` + `ro.hardware.vulkan=pastel` as software rendering, causing a false warning even when hardware acceleration works.
- **Patch mechanism**: The [generator](make_services_jar.py) locates the unique `pastel\0` string in `classes3.dex` and replaces it in-place with same-length `paste1\0`, preserving DEX offsets while updating the DEX SHA-1, Adler-32 and ZIP entry CRCs.
- **Scope**: Affects only this driver-name check; integration-tool and DMA-heap warnings remain independent. Verify actual acceleration via RenderEngine and device status.

| File | SHA-256 |
|---|---|
| Stock JAR | `8c5b2d79045de041cde92f83d9949c15a4e7553216aa974f36e273c2da0711d2` |
| Patched output | `f1f8131ffa032e15eb8195ba3d5205d8f210b2e3f1de068aaa6c571f1faa465c` |

## Verify, install and restore

Write operations require `sudo`. After the preview, enter `y` or `yes` at `Continue? [y/N]`. Output and errors stay visible in the terminal; the final line identifies the `deploy-*.log` beside the installer, following the result and exit code. No deployment log is created for a missing privilege, a cancelled run or a read-only check. For standalone use, copy `scripts/deploy-audit.py` beside the installer.

Run one command **from the checkout root in WSL**. The [installer](deploy.sh) requires `root` to mount `/var/lib/waydroid/images/system.img` read-only via EROFS loop, and assumes the Waydroid-ACC launcher and writable overlay are configured.

> [!WARNING]
> **Save app state first**: replacing `services.jar` restarts the Waydroid container.

| Action | Command | Effect |
|---|---|---|
| Verify only | `sudo bash misc/gpu-boot-warning/deploy.sh verify` | Generates and checks both digests in temporary storage; leaves services and overlay untouched |
| Install manually | `sudo bash misc/gpu-boot-warning/deploy.sh install` | Reads the live JAR while Waydroid is running, backs it up, and writes the patched JAR |
| Restore stock | `sudo bash misc/gpu-boot-warning/deploy.sh restore` | Restores stock from the read-only image (also supports offline recovery if a recognized writable-layer JAR remains after boot failure) |
| Generate file only | `python3 misc/gpu-boot-warning/make_services_jar.py "/path/to/stock.jar" "/path/to/patched.jar"` | Python 3 without `root`; verifies input/output hashes and writes a new output file |

### Safety behavior

1. Acquires deployment and launch locks; skips if already patched, and rejects unknown hashes.
2. Prints and writes a verified `before.jar` backup before stopping the container.
3. Waits for the overlay to unmount, atomically replaces the file under `overlay_rw/system/system/framework/`, and verifies both `sys.boot_completed` and the live JAR digest after restart.
4. Always run `restore` before upgrading the system image so the old writable-layer JAR does not shadow the new framework.
