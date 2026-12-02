# 宿主运行时、构建与离线部署

[模块地图](../README.md) · [English](#english)

## 上游基准

Waydroid 1.6.3 负责管理 Android LXC 容器，WSLg 提供父级 Wayland 桌面窗口；嵌套 Weston、共享纹理 broker 和镜像读取服务运行在 WSL 发行版宿主侧。

## 修改原因

Android/Mesa 导出纹理，Weston 在 WSL 中导入。两端使用同一套句柄和归还协议。安装器将两端的配套文件从构建目录复制到各自的运行位置。

## 修改内容

- **源码构建（`scripts/build.sh`）**：校验工具链和第三方归档，解包GLES 使用的 Mesa 26.0.8、DZN ICD 使用的 Mesa 26.3.0 与 Weston 14.0.2并应用源码覆盖，将宿主与 Android 用户态产物及 `SHA256SUMS` 写入 `out/build/`（环境支持时自动运行共享纹理像素自检）。
- **宿主常驻与按需服务（`src/services/systemd/`）**：
  - `waydroid-acc-input.service`：运行 `input-broker`，负责接收 Android 侧发布的纹理/完成 fd 并维护内容代次。
  - `waydroid-acc-consumer.service`：运行 `texture-consumer`，在需要 CPU 像素或导入失败时生成对应代次的镜像。
  - `waydroid-acc-weston.service`：运行加载定制模块的嵌套 Weston 14.0.2（`libweston-14.so.0`、`gl-renderer.so`、`wayland-backend.so`）。
  - `waydroid-acc-touch.service`：运行 `virtual-touch` 与 `waydroid-acc-touch-node`，按启动分辨率创建虚拟多点触屏并发布到容器。
- **部署与启动（`deploy.sh` 与 `waydroid-acc-start`）**：
  - 部署器先核对产物目录的校验清单和文件哈希，再将宿主库、二进制、systemd 模板与 Android overlay 逐文件安装到 `/var/lib/waydroid-acc/runtime/acc/` 及容器对应路径。
  - 部署器从参数指定目录（默认当前目录）读取同一套产物，识别原版或 ACC。宿主程序安装在 `releases/`，`current` 指向活动版本。原版和升级前的备份分别名为 `deploy.stock.*` 和 `deploy.acc.*`；轮换和恢复命令见[部署流程](../../README.md#3-部署流程)。
  - 部署成功后禁用 `waydroid-container.service` 开机自启，日常通过 `sudo waydroid-acc-start` 显式拉起容器与嵌套 Weston。

源码入口：[build](../../scripts/build.sh) · [installer](../../scripts/deploy.sh) · [services](../../src/services/systemd/) · [launcher](../../src/services/waydroid-acc-start)

## 仍然存在的问题

- 已配置实例复用现有 vendor-base；[原版首次安装](../../README.md#3-部署流程)从镜像生成同一文件并准备两个客体驱动目录。两条路径均要求可用的 WSL 图形环境和指定普通会话用户。
- 更换 Android 镜像时需重新匹配 SurfaceFlinger、libgui 和 SystemUI 私有 HWUI。[平台文件与构建入口](RELEASE.md)。

## 后续改进方向

- 适配其他系统镜像前，先核对 vendor ELF 身份与布局，再依次完成**冷启动**、**窗口显示**、**GPU 导入失败恢复**和**卸载恢复**四项验证，之后再更新分发清单。
- 优化跨线程/跨进程异步交接时，用同一帧或内容代次对齐应用渲染、Mesa flush、HWC 通知与 Weston 归还；拆开 CPU 执行、工作线程等待和 GPU 完成时间，再按关键路径估算收益。

---

<a id="english"></a>

# Host runtime, build and deployment

[Module map](../README.md#english)

## Upstream baseline

Waydroid 1.6.3 manages the Android container and WSLg provides the parent Wayland desktop. Nested Weston, the texture broker and the mirror reader run inside the WSL distribution.

## Why change it?

Exporters and importers must agree on handle formats and release semantics. The installer copies matching components from the build output to their guest and host runtime paths.

## What changed?

- **Source build (`scripts/build.sh`)**: Verifies toolchains and vendor archives, unpacks Mesa 26.0.8 for GLES, Mesa 26.3.0 for the DZN ICD and Weston 14.0.2, applies overlays, and writes userspace artifacts plus `SHA256SUMS` to `out/build/` (a supported Waydroid automatically gets the shared-texture pixel check).
- **Host services (`src/services/systemd/`)**:
  - `waydroid-acc-input.service`: runs `input-broker` to bind texture/completion FDs to content generations.
  - `waydroid-acc-consumer.service`: runs `texture-consumer` to materialize CPU mirrors when needed or when GPU import fails.
  - `waydroid-acc-weston.service`: runs nested Weston 14.0.2 with the modified `libweston-14.so.0`, `gl-renderer.so` and `wayland-backend.so`.
  - `waydroid-acc-touch.service`: runs `virtual-touch` and `waydroid-acc-touch-node` to create and publish the virtual multitouch node.
- **Deployment and launch (`deploy.sh` & `waydroid-acc-start`)**:
  - Checks payload manifests and installs host libraries, executables, rendered systemd units and Android overlays under `/var/lib/waydroid-acc/runtime/acc/` and the container paths.
  - The installer reads one artifact directory (default: current directory), detects stock or ACC and installs the host runtime under `releases/` with a `current` link. Stock and pre-upgrade snapshots use `deploy.stock.*` and `deploy.acc.*`; see [retention and restore](../../README.en.md#3-deployment).
  - Disables automatic `waydroid-container.service` boot startup so sessions launch explicitly via `sudo waydroid-acc-start`.

Source entry points: [build](../../scripts/build.sh) · [installer](../../scripts/deploy.sh) · [services](../../src/services/systemd/) · [launcher](../../src/services/waydroid-acc-start)

## Remaining limitations

- Existing instances reuse vendor-base; [stock bootstrap](../../README.en.md#3-deployment) regenerates it and stages both guest driver layouts. Both paths require a working WSL graphics environment and a non-root session account.
- A different Android image requires matching SurfaceFlinger, libgui and private SystemUI HWUI binaries. See [platform files and build inputs](RELEASE.md#english).

## Next steps

- When porting to another image, verify vendor ELF identity and layouts, then validate cold boot, presentation, GPU-import failure recovery and uninstall/restore before updating distribution manifests.
- For asynchronous handoffs, align rendering, Mesa flush, HWC notification and Weston release by frame or generation, separating CPU work, worker waits and GPU completion along the critical path.
