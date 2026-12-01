# Windows 回环 ADB 转发：配置与验证

[模块概览](../../docs/misc/ADB.md) · [English](#english)

本转发能力由[运行包](../../README.md#3-部署流程)中的启动命令 `waydroid-acc-start` 自动创建与维护，本目录仅保存配置与排查说明。

## 启动与授权

- **动态转发机制**：`waydroid-acc-start` 读取容器 `eth0` 的当前 IPv4 地址，检查安全 ADB 配置并探测容器 TCP `5555` 端口；就绪后创建临时 systemd socket 监听 `127.0.0.1:15555`，由 `systemd-socket-proxyd` 转发至容器。
- **传输与生命周期**：开启 `NoDelay=yes` 降低小包延迟；转发单元随容器停止而自动销毁，首次连接需在 Android 弹窗中确认调试密钥。

配置入口：[startup and transient socket](../../src/services/waydroid-acc-start)

在 Windows 端连接并验证授权（要求容器属性 `ro.adb.secure=1`；授权后的 shell 返回 UID `2000`）：

```powershell
adb connect 127.0.0.1:15555
adb -s 127.0.0.1:15555 shell id -u
```

## 无法连接时如何区分故障

| 现象 | 含义 | 排查方式 |
|---|---|---|
| `adb devices` 显示 `unauthorized` | 端口转发与容器通路正常，但客户端密钥尚未获授权 | 解锁 Android 画面并在弹窗中确认授权 |
| 端口拒绝连接（Connection refused） | 回环监听未创建或容器 `5555` 未就绪 | 在 WSL 查看 `systemctl status waydroid-adb-local.socket`，并检查 Android「开发者选项」与「USB 调试」（启动脚本仅在开发者选项仍开启时自动恢复被镜像重置的调试开关） |

---

<a id="english"></a>

# Windows loopback ADB: setup and checks

[Overview](../../docs/misc/ADB.md#english)

Forwarding is provided by the [runtime launcher](../../README.en.md#3-deployment); this directory documents setup and troubleshooting.

## Startup and authorization

- **Dynamic relay**: `waydroid-acc-start` resolves the container’s `eth0` IPv4 address, verifies `ro.adb.secure=1` and probes TCP port `5555`. It then launches a transient systemd socket on `127.0.0.1:15555` backed by `systemd-socket-proxyd`.
- **Latency and lifetime**: `NoDelay=yes` reduces small-write stalls; the relay stops automatically with the container, and the first connection must be authorized in Android.

Entry point: [startup and transient socket](../../src/services/waydroid-acc-start)

Connect from Windows and verify an authorized shell (returns UID `2000`):

```powershell
adb connect 127.0.0.1:15555
adb -s 127.0.0.1:15555 shell id -u
```

## Distinguishing connection failures

| Symptom | Meaning | Next step |
|---|---|---|
| `adb devices` shows `unauthorized` | Relay works, but client RSA key awaits approval | Unlock Android and approve the debugging prompt |
| Connection refused | Socket listener was not created or `5555` unreachable | Check `systemctl status waydroid-adb-local.socket` in WSL, and verify Developer options and USB debugging in Android (the launcher restores a reset debugging flag only if Developer options stay enabled) |
