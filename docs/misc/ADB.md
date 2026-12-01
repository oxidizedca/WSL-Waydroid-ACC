# Windows 到 Waydroid 的 ADB 转发

[模块地图](../README.md) · [English](#english) · [子项目详细说明](../../misc/adb/README.md)

## 上游基准

Waydroid 容器通过虚拟网桥网络（`eth0`）暴露 `adbd` 服务；Android 自身负责调试开关、密钥授权与 Windows 客户端指纹验证。

## 修改原因

Waydroid 容器每次重启后的 DHCP IP 地址可能变化。Windows 侧调试和截图工具需要一个**固定不变**的本地入口，并且只允许本机访问，避免调试端口暴露到外部网络。

## 修改内容

- **固定回环转发**：`waydroid-acc-start` 在启动容器后动态读取容器 `eth0` 的当前 IPv4 地址，并创建临时 systemd socket 代理，将 Windows 侧的固定回环地址 `127.0.0.1:15555` 转发到容器的 `5555` 端口。
- **低延迟与安全约束**：
  - 代理启用 `NoDelay=yes`（`TCP_NODELAY`），减少小块数据包与 ADB 应答的发送等待。
  - 要求容器开启 `ro.adb.secure=1`，Android `adbd` 仍执行完整的 RSA 密钥授权弹窗验证。
  - 转发单元通过 `StopPropagatedFrom=waydroid-container.service` 绑定到容器生命周期，停止容器时自动清理。

<a id="fig-a1-zh"></a>

**图 A1：从 Windows 连接到已授权的 adbd**

```mermaid
flowchart LR
  A["waydroid-acc-start"] -.->|"查询当前容器 IP"| P["WSL 回环转发"]
  W["ADB02 · Windows ADB 端"] <-->|"127.0.0.1:15555"| P
  P <-->|"容器 IP:5555"| D["Android adbd"]
  D -->|"密钥已授权"| S["ADB01 · 已授权 ADB 会话"]
  D -->|"待用户确认"| U["unauthorized"]
```

**同号接读：** [ADB01 · 会话用途：截图](SCREENCAP.md#fig-a2-zh) · [ADB02 · 查看 PNG 返回端](SCREENCAP.md#fig-a2-zh)

## 仍然存在的问题

- 连接正常与否仍依赖容器网络就绪、`adbd` 可达及 Android 密钥授权。
- 若 Windows 端显示 `unauthorized`，说明端口转发和容器连接均已通畅，只需在 Android 画面中解锁并确认调试密钥弹窗。

## 后续改进方向

评估传输层优化时，建议使用固定字节流（例如固定 PNG 文件）重放传输，并将传输时间与 Android 抓帧、PNG 编码及客户端解码时间分开计量。

---

<a id="english"></a>

# Windows-to-Waydroid ADB forwarding

[Module map](../README.md#english) · [Detailed guide](../../misc/adb/README.md#english)

## Upstream baseline

Waydroid exposes `adbd` over its container network (`eth0`). Android owns debugging authorization and Windows client-key verification.

## Why change it?

The container’s DHCP IP address can change across restarts. Windows tools need a **stable** endpoint restricted to the local loopback interface rather than exposing ADB externally.

## What changed?

- **Fixed loopback relay**: After starting the container, `waydroid-acc-start` resolves the container’s current `eth0` IPv4 address and starts a transient systemd socket proxy forwarding `127.0.0.1:15555` to `<container-IP>:5555`.
- **Low-latency and security constraints**:
  - Uses `NoDelay=yes` to reduce small-packet stalls.
  - Requires `ro.adb.secure=1` so Android `adbd` continues to enforce client key authorization.
  - Binds lifetime via `StopPropagatedFrom=waydroid-container.service`, stopping automatically with the container.

<a id="fig-a1-en"></a>

**Figure A1: From Windows to an authorized adbd session**

```mermaid
flowchart LR
  A["waydroid-acc-start"] -.->|"Resolve current IP"| P["WSL loopback proxy"]
  W["ADB02 · Windows ADB endpoint"] <-->|"127.0.0.1:15555"| P
  P <-->|"Container IP:5555"| D["Android adbd"]
  D -->|"Authorized key"| S["ADB01 · Authorized ADB session"]
  D -->|"Approval pending"| U["unauthorized"]
```

**Follow the same ID:** [ADB01 · session use: screenshot](SCREENCAP.md#fig-a2-en) · [ADB02 · PNG response endpoint](SCREENCAP.md#fig-a2-en)

## Remaining limitations

- Connectivity depends on container networking, a reachable `adbd` and Android authorization.
- `unauthorized` indicates that the relay and device connection work, and the client key still awaits approval in Android.

## Next steps

Evaluate transport changes with a fixed byte stream, timing capture, PNG encoding, transport and decoding separately.
