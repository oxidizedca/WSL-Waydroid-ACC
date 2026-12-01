# Weston 窗口模式、坐标映射与触点生命周期

[模块概览](../../docs/misc/WINDOW-INPUT.md) · [English](#english)

## 上游基准

Weston 14.0.2 的 Wayland 后端将父窗口事件转发到 seat；Android `InputReader` 读取容器内暴露的 Linux `evdev` 设备节点。

## 修改原因

外窗缩放或等比留黑边时，画面显示与输入坐标映射必须使用同一块内容矩形；触控手势需要触点事件流，而基于 `minitouch` 的工具需要可枚举的多点 `evdev` 设备。

## 修改内容

- **窗口几何与坐标反算**：
  - `-w fix` 请求固定外窗尺寸；`-w ratio` 保持 Android 输出分辨率，在居中内容矩形内绘制并以同一矩形反算输入坐标。默认采用可自由缩放窗口与 `-m pointer`。
- **触摸与双指缩放（`-m touch`）**：
  - 左键按下、拖动与松开转换为单指触摸。
  - 按住 `Ctrl` + 左键拖动达到 **4 个输出坐标单位**后生成两枚对称触点：`(x, y)` 与 `(宽−1−x, 高−1−y)`。当默认抓取中仅存在这两个合成触点时，结束手势会先向客户端发送取消事件再释放内部触点，避免误触发点击。
- **WSL 虚拟多点触屏**：
  - 由 WSL 通过 `uinput` 创建多点设备，仅把对应的 `eventN` 节点映射入容器；轴上限随启动分辨率生成（例如 `1280×720` 对应 `0–1279` 与 `0–719`）。

源码入口：[Wayland backend](../../src/weston/libweston/backend-wayland/wayland.c) · [fit rectangle](../../src/weston/libweston/acc-fit.h) · [uinput](../../src/host/virtual-touch.c) · [event publish](../../src/services/waydroid-acc-touch-node)

<a id="fig-i2-zh"></a>

**图 I2：Ctrl＋拖动的双指生命周期**

```mermaid
flowchart LR
  A["IN01 · Ctrl＋左键缩放入口"] --> B["等待拖动"]
  B -->|"提前结束"| No["不发触点"]
  B -->|"移动达到 4 单位"| C["发两个对称 DOWN"]
  C --> D["拖动：成对 MOTION"]
  D -->|"独占默认抓取"| Cancel["先向客户端发 cancel"]
  D -->|"其他情形"| Up["释放两个内部触点"]
  Cancel --> Up
```

**同号接读：** [IN01 · 回到输入分支](../../docs/misc/WINDOW-INPUT.md#fig-i1-zh)

### 虚拟触屏的生存期

- [触屏服务](../../src/services/systemd/waydroid-acc-touch.service)持有 `uinput` 文件描述符，注册带 `INPUT_PROP_DIRECT` 的 Type B 多点设备（**10 个触点槽**，压力范围 **0–255**）。
- 节点管理程序通过 `UI_GET_SYSNAME` 与 `sysfs` 解析出内核设备号，设置 `root:input 0660` 权限后发布进容器；停止服务时校验设备号与 inode 后移除节点。
- 以 `1280×720` 启动时，`minitouch` 握手返回的设备能力行应为：`^ 10 1279 719 255`。

## 仍然存在的问题

指针转触摸与虚拟 `evdev` 设备各自独立；父窗口收到输入事件的时刻与 Android 光标图层提交显示的时刻也属于不同时间边界。

## 后续改进方向

在跨屏 DPI、失焦和连续缩放中验证边缘命中与手势取消边界；以同一次移动事件对齐 Weston 收件、Android 收件和光标帧提交。

---

<a id="english"></a>

# Weston window geometry, coordinate mapping and contact lifecycle

[Overview](../../docs/misc/WINDOW-INPUT.md#english)

## Upstream baseline

Weston 14.0.2’s Wayland backend forwards parent-window events to a seat; Android’s `InputReader` consumes Linux `evdev` devices.

## Why change it?

Rendering and coordinate mapping must share one content rectangle after resizing. Gesture-driven apps require touch streams, while `minitouch`-based tools need an enumerable multitouch `evdev` device.

## What changed?

- **Window geometry**: `-w fix` requests a fixed outer window; `-w ratio` keeps the Android resolution centered with black bars and uses that rectangle for inverse coordinate mapping. Defaults are free resizing and `-m pointer`.
- **Mouse-to-touch and pinch (`-m touch`)**: Left-button drags map to a single contact. `Ctrl`+left drag past **4 output units** emits two mirrored contacts `(x, y)` and `(width−1−x, height−1−y)`; when only those synthetic contacts hold the default grab, gesture cancellation precedes internal release to avoid a spurious tap.
- **Virtual touchscreen**: A WSL `uinput` device exposes only its `eventN` node to Android, sizing axis limits to the startup resolution (`0–1279` and `0–719` at `1280×720`).

Source entry points: [Wayland backend](../../src/weston/libweston/backend-wayland/wayland.c) · [fit rectangle](../../src/weston/libweston/acc-fit.h) · [uinput](../../src/host/virtual-touch.c) · [event publish](../../src/services/waydroid-acc-touch-node)

<a id="fig-i2-en"></a>

**Figure I2: Two-contact lifecycle for Ctrl+drag**

```mermaid
flowchart LR
  A["IN01 · Ctrl+drag pinch entry"] --> B["Arm pinch"]
  B -->|"End early"| No["No contacts"]
  B -->|"Drag ≥ 4 units"| C["Two mirrored<br/>DOWNs"]
  C --> D["Paired MOTION"]
  D -->|"Exclusive default grab"| Cancel["Cancel client<br/>stream first"]
  D -->|"Otherwise"| Up["Release both<br/>internal contacts"]
  Cancel --> Up
```

**Follow the same ID:** [IN01 · input branch overview](../../docs/misc/WINDOW-INPUT.md#fig-i1-en)

### Virtual touchscreen lifetime

- The [touch service](../../src/services/systemd/waydroid-acc-touch.service) holds the `uinput` FD for a Type B `INPUT_PROP_DIRECT` device with **10 slots** and **0–255** pressure.
- The node manager resolves its major/minor via `UI_GET_SYSNAME` and `sysfs`, publishes a `root:input 0660` node inside the container, and checks both device number and inode before cleanup.
- At `1280×720`, the `minitouch` capability header reads `^ 10 1279 719 255`.

## Remaining limitations

Pointer translation and the `evdev` device have separate event sources; parent input arrival and Android cursor-layer submission occur on separate timelines.

## Next steps

Exercise hit testing and gesture cancellation across mixed DPI, focus loss and resize, and correlate Weston input, Android delivery and cursor frames for the same motion.
