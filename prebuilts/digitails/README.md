# Digitalis 预编译包部署

[English](#english) · [源码补丁与改动说明](../../misc/digitails/README.md)

写入操作需要 `sudo`。脚本先预览修改范围；在 `Continue? [y/N]` 输入 `y` 或 `yes` 后才开始。终端实时显示输出和错误，结束时打印结果、退出码和脚本旁的 `deploy-*.log` 路径。权限不足、取消或只读检查均不创建部署日志。

适用于已配置 ACC、支持 ARM64 的 Android 16 QPR2（`BP4A.251205.006`）Waydroid。安装和恢复会中断当前会话，请先保存应用进度。

从仓库根目录取回归档并执行以下命令：

```bash
git lfs pull --include="prebuilts/digitails/*.tar.gz"
```

也可将整个目录复制到另一台 WSL 主机，在副本内将下列命令中的 `prebuilts/digitails/deploy.sh` 换为 `./deploy.sh`。脚本默认读取自身所在目录的归档、校验清单和辅助脚本，不依赖源码树。

```bash
bash prebuilts/digitails/deploy.sh verify       # 离线核对归档、74 项载荷、3 份许可与声明文件、4 份补丁
sudo bash prebuilts/digitails/deploy.sh install
sudo bash prebuilts/digitails/deploy.sh check   # 在容器运行时检查安装结果，只读
```

**仅在需要回退时执行**，将示例目录替换为安装时打印的备份路径：

```bash
sudo bash prebuilts/digitails/deploy.sh restore "/var/lib/waydroid-acc/backups/digitalis/before-XXXXXXXX"
```

---

<a id="english"></a>

# Deploy the Digitalis prebuilt package

[Source patches and changes](../../misc/digitails/README.md#english)

Write operations require `sudo`. After the preview, enter `y` or `yes` at `Continue? [y/N]`. Output and errors stay visible in the terminal; the final line identifies the `deploy-*.log` beside the installer, following the result and exit code. No deployment log is created for a missing privilege, a cancelled run or a read-only check.

Use an ARM64-enabled Android 16 QPR2 (`BP4A.251205.006`) Waydroid with ACC configured. Installing or restoring interrupts the session; save your application progress first.

From the checkout root, fetch the archive and run the installer:

```bash
git lfs pull --include="prebuilts/digitails/*.tar.gz"
```

For offline use, copy this entire directory to the target WSL host and use `./deploy.sh` instead of `prebuilts/digitails/deploy.sh` inside the copy. By default the installer reads the adjacent archive, checksum manifest and helper script; it does not need the source tree.

```bash
bash prebuilts/digitails/deploy.sh verify       # Offline: archive, 74 payloads, 3 license/notice files and 4 patches
sudo bash prebuilts/digitails/deploy.sh install
sudo bash prebuilts/digitails/deploy.sh check   # Read-only installation check against a running container
```

**Only to roll back:** replace the example directory with the backup path printed during installation.

```bash
sudo bash prebuilts/digitails/deploy.sh restore "/var/lib/waydroid-acc/backups/digitalis/before-XXXXXXXX"
```
