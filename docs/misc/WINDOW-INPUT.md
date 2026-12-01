# Weston 窗口、坐标与触摸输入

[模块地图](../README.md) · [English](#english) · [子项目详细说明](../../misc/window-input/README.md)

## 上游基准

Weston 14.0.2 的 Wayland 后端负责将父窗口事件转发到 seat；Android `InputReader` 则从容器内可见的 Linux `evdev` 设备节点读取物理/虚拟输入事件。

## 修改原因

1. **显示与坐标一致**：当外窗大小固定或按比例缩放留黑边时，画面绘制矩形与指针反算坐标必须共用同一块 Android 内容矩形。
2. **手势与自动化需求**：部分 Android 应用/游戏需要触摸与双指缩放手势，而 `minitouch` 等测试/辅助工具需要可枚举的多点触控 `evdev` 设备节点。

## 修改内容

- **窗口几何控制（`wayland-backend.so` + `acc-fit.h`）**：
  - 默认启用可自由缩放窗口与普通鼠标模式（`-m pointer`）。
  - `-w fix` 通过 `xdg-shell` 请求固定外窗尺寸；`-w ratio` 保持 Android 内容分辨率不变，按原比例居中绘制（其余区域留黑），并用同一内容矩形反算输入坐标。
- **鼠标转触摸与双指缩放（`-m touch`）**：
  - 将内容区内的左键按下、拖动与松开转换为单指触摸事件；空移、右键和滚轮不产生鼠标事件。
  - `Ctrl` + 左键拖动达到至少 **4 个输出坐标单位**后，以 **Android 画面中心**为对称中心生成双指缩放手势（一指跟随光标，另一指镜像对称移动），结束时按需先取消再释放内部触点，防止误判为点击。
- **WSL 虚拟多点触屏（`virtual-touch` + `waydroid-acc-touch-node`）**：
  - 在 WSL 侧通过 `uinput` 创建 Type B 多点触屏设备，并仅将该设备对应的 `eventN` 节点发布进容器。
  - 坐标轴上限随启动分辨率动态生成（例如 `1280×720` 对应 `0–1279` 与 `0–719`）。

源码入口：[Wayland backend](../../src/weston/libweston/backend-wayland/wayland.c) · [fit rectangle](../../src/weston/libweston/acc-fit.h) · [uinput](../../src/host/virtual-touch.c) · [event publish](../../src/services/waydroid-acc-touch-node)

<a id="fig-i1-zh"></a>

**图 I1：Weston 输入与虚拟触屏**

```mermaid
flowchart LR
  A["父窗口鼠标"] --> B["Weston 映射到内容坐标"]
  B -->|"-m pointer"| P["指针事件"]
  B -->|"-m touch"| T["合成触点"]
  P --> D["Android"]
  T -->|"单指"| D
  T --> Pinch["IN01 · Ctrl＋左键缩放入口"] --> D
  V["WSL 虚拟触屏"] -->|"只映射对应 eventN"| E["容器 evdev"]
  E --> D
```

**同号接读：** [IN01 · 展开双指手势](../../misc/window-input/README.md#fig-i2-zh)

## 仍然存在的问题

- Weston 指针转触摸与 `uinput` 虚拟触屏属于两条互相独立的事件源。
- 父窗口收到输入事件的时刻与 Android 光标图层实际提交显示的时刻也属于不同测点。

## 后续改进方向

- 在跨屏 DPI 切换、窗口失焦和连续缩放场景下重点检查边缘命中与手势取消边界。
- 对齐同一次移动事件在 Weston 收件、Android 收件和光标图层提交三处的时序，评估输入端到端延迟。

---

<a id="english"></a>

# Weston window geometry and touch input

[Module map](../README.md#english) · [Detailed guide](../../misc/window-input/README.md#english)

## Upstream baseline

Weston 14.0.2’s Wayland backend forwards parent-window events into a seat; Android’s `InputReader` consumes Linux `evdev` nodes exposed inside the container.

## Why change it?

1. **Consistent geometry**: Rendering and inverse pointer mapping must use the exact same Android content rectangle when the outer window is fixed or letterboxed.
2. **Touch gestures and automation**: Gesture-driven apps need touch contacts and pinch support, while `minitouch`-based tools require an enumerable multitouch `evdev` device.

## What changed?

- **Window geometry (`wayland-backend.so` + `acc-fit.h`)**:
  - Defaults to a freely resizable window with `-m pointer`.
  - `-w fix` requests a fixed outer window via `xdg-shell`; `-w ratio` keeps Android’s resolution centered at its original aspect ratio with black bars and maps coordinates inversely against that content rectangle.
- **Mouse-to-touch and pinch (`-m touch`)**:
  - Converts left-button press/drag/release inside the content area to a single touch contact (suppressing hover, right-click and wheel mouse events).
  - `Ctrl` + left drag past **4 output coordinate units** emits two mirrored contacts `(x, y)` and `(width−1−x, height−1−y)` around the content center, cancelling active client streams before releasing internal contacts to avoid spurious taps.
- **WSL virtual multitouch (`virtual-touch` + `waydroid-acc-touch-node`)**:
  - Creates a Type B `uinput` device on the host and publishes only its `eventN` node into the container, sizing axis ranges to the startup resolution (`0–1279` and `0–719` at `1280×720`).

Source entry points: [Wayland backend](../../src/weston/libweston/backend-wayland/wayland.c) · [fit rectangle](../../src/weston/libweston/acc-fit.h) · [uinput](../../src/host/virtual-touch.c) · [event publish](../../src/services/waydroid-acc-touch-node)

<a id="fig-i1-en"></a>

**Figure I1: Weston input and the virtual touchscreen**

```mermaid
flowchart LR
  A["Parent pointer"] --> B["Weston maps to content coordinates"]
  B -->|"-m pointer"| P["Pointer events"]
  B -->|"-m touch"| T["Synthetic contacts"]
  P --> D["Android"]
  T -->|"Single touch"| D
  T --> Pinch["IN01 · Ctrl+drag pinch entry"] --> D
  V["WSL virtual touchscreen"] -->|"Map its eventN only"| E["Container evdev"]
  E --> D
```

**Follow the same ID:** [IN01 · expand the pinch gesture](../../misc/window-input/README.md#fig-i2-en)

## Remaining limitations

- Pointer-to-touch translation and the virtual `evdev` device are independent input sources.
- Parent input arrival and Android cursor-layer submission occur on separate timelines.

## Next steps

- Test edge hit-testing and gesture cancellation across mixed DPI, focus loss and window resizes.
- Correlate Weston input arrival, Android delivery and cursor-frame submission for the same motion event.
