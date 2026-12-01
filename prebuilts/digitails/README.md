# Digitalis 预编译包部署

[English](#english) · [源码补丁与改动说明](../../misc/digitails/README.md)

适用于已配置 ACC、支持 ARM64 的 Android 16 QPR2（`BP4A.251205.006`）Waydroid。安装和恢复会中断当前会话，请先保存应用进度。

从仓库根目录取回归档，然后进入本目录：

```bash
git lfs pull --include="prebuilts/digitails/*.tar.gz"
cd prebuilts/digitails
```

也可将整个目录复制到另一台 WSL 主机，直接在副本中运行下列命令。脚本默认读取自身所在目录的归档、校验清单和辅助脚本，不依赖源码树。

```bash
bash deploy.sh verify       # 离线核对归档、74 项载荷、3 份许可与声明文件、4 份补丁
sudo bash deploy.sh install
sudo bash deploy.sh check   # 在容器运行时检查安装结果，只读
# 如需恢复，请使用安装时打印的备份路径：
sudo bash deploy.sh restore "/path/to/digitalis-backup"
```

---

<a id="english"></a>

# Deploy the Digitalis prebuilt package

[Source patches and changes](../../misc/digitails/README.md#english)

Use an ARM64-enabled Android 16 QPR2 (`BP4A.251205.006`) Waydroid with ACC configured. Installing or restoring interrupts the session; save your application progress first.

From the checkout root, fetch the archive and enter this directory:

```bash
git lfs pull --include="prebuilts/digitails/*.tar.gz"
cd prebuilts/digitails
```

For offline use, copy this entire directory to the target WSL host and run the following commands inside it. By default the installer reads the adjacent archive, checksum manifest and helper script; it does not need the source tree.

```bash
bash deploy.sh verify       # Offline: archive, 74 payloads, 3 license/notice files and 4 patches
sudo bash deploy.sh install
sudo bash deploy.sh check   # Read-only installation check against a running container
# To restore, use the backup path printed by the installer:
sudo bash deploy.sh restore "/path/to/digitalis-backup"
```
