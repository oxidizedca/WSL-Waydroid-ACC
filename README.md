# WSL-Waydroid-ACC

简体中文 | [English](README.en.md)

## 1. 项目简介

**WSL-Waydroid-ACC 是面向 WSL2 的 x86_64 Waydroid 整合项目，目前处于 alpha 阶段。** 以已有的 Waydroid 实例为基础，让 Android 应用能在 Windows 桌面上使用宿主 GPU，并把窗口、输入、调试和可选的 ARM64 应用兼容方案放在同一套文档和工具中。安装前需准备 WSL 发行版和 Waydroid 系统镜像。

本项目由 DeepSeek V4.1 Flash 1017 与 GPT-6.2 Astra 完成。ACC 会替换 Android 图形库，执行系统完整性检查的应用可以识别这些改动。

| 组成 | 提供的能力 |
| --- | --- |
| GPU 加速与桌面集成 | Mesa D3D12 使用 Windows 宿主 GPU 渲染，符合条件的画面通过共享纹理交给嵌套 Weston 显示。运行包还提供窗口尺寸与比例控制、鼠标转触摸、虚拟多点触屏、Windows 回环地址上的 ADB 转发和无损 PNG 截图。[运行包](https://github.com/oxidizedca/WSL-Waydroid-ACC/releases) · [集成说明与测试](docs/README.md) |
| ARM64 应用兼容（可选） | Digitalis 让 x86_64 Waydroid 可以运行 ARM64 应用。当前版本包含 CC1、短叶内联、地址算术短叶与 RCX 移位优化，通过 Waydroid overlay 单独安装，不依赖 KernelSU。[部署包](prebuilts/digitails/) · [源码补丁与说明](misc/digitails/README.md) |
| Android 系统调优（可选） | 通过 KernelSU 模块让 SurfaceFlinger 按需编译着色器，以降低内存占用；模块面向匹配的原版 SurfaceFlinger。[模块原理与适用范围](docs/misc/SF-PREWARM.md) |

ACC 预编译运行包通过 [GitHub Releases](https://github.com/oxidizedca/WSL-Waydroid-ACC/releases) 分发，见[部署流程](#3-部署流程)。部署完成后不依赖源码或 NDK。

[图形运行包的文件、构建顺序、进程分流及原版镜像安装前提](docs/core/RELEASE.md)。

## 2. 项目文档

从[开发者模块地图](docs/README.md)开始：按上游基准解释本项目新增、替换和保留了什么。

- **读一帧**：[EGL/GLES 与 Mesa](docs/core/GLES-MESA.md) → [应用帧与 broker](docs/core/FRAME-BROKER.md) → [HWC 与嵌套 Weston](docs/core/DISPLAY.md)。
- **读 Vulkan 系统**：[DZN HAL/ICD](docs/core/VULKAN.md) 与 [SurfaceFlinger/HWUI](docs/core/SYSTEM-RENDERING.md) 分别说明窗口呈现、系统合成与各自的测量结果。
- **读应用兼容**：[Digitalis](docs/misc/DIGITALIS.md) 处理 ARM64 指令转译；[视频与位图](docs/core/VIDEO-BITMAP.md) 说明解码平面和像素如何交给图形栈。
- Windows 侧工具：[ADB 转发](docs/misc/ADB.md) · [虚拟触屏](docs/misc/WINDOW-INPUT.md) · [无损截图](docs/misc/SCREENCAP.md)。
- [开机 GPU 加速误报修正](docs/misc/GPU-BOOT-WARNING.md)

## 3. 部署流程

**ACC 运行包** 可从 [GitHub Releases](https://github.com/oxidizedca/WSL-Waydroid-ACC/releases) 下载，内容如下：

```text
.
├── deploy.sh                  # 校验、安装、升级与恢复入口
├── deploy-audit.py            # 写入确认与文件修改报告
├── migrate-layout.py          # 旧版安装的目录迁移工具
├── SHA256SUMS                 # 安装器、根目录许可与声明、libdeflate 声明和三份子清单
├── LICENSE                    # 项目许可证
├── THIRD_PARTY_NOTICES.md     # 按组件索引版权、许可证和 NOTICE
├── licenses/                  # 第三方许可与 NOTICE 原文，含 Android 平台 NOTICE.xml.gz
│   └── SHA256SUMS             # 本目录各文件的 SHA-256（清单自身除外）
├── vendor/libdeflate-COPYING  # PNG 压缩器的上游版权及许可原文
├── host/                      # WSL 宿主 EGL/Gallium 及 host/SHA256SUMS
└── runtime/                   # 驱动、平台文件、工具、服务模板及 runtime/SHA256SUMS
```

Waydroid 镜像需另行准备

WSL 内核、模块盘可使用 [prebuilt kernel](prebuilts/kernel)

[Digitalis](prebuilts/digitails/README.md) 和 [KernelSU](prebuilts/kernelsu/README.md) 是独立的可选组件。

### 解压并校验 ACC 运行包

解压后进入包含 `deploy.sh` 的目录：

```bash
bash deploy.sh verify
```

`verify` 离线核对顶层清单，再逐文件核对 `host/`、`runtime/` 和 `licenses/`。缺少必需声明或内容与清单不符时校验失败。分发 Release 时请打包整个 `out/build/`。**校验成功后**，继续在含有 `deploy.sh` 的目录操作。已有完整 ACC 的实例直接跳到[部署或升级 ACC](#部署或升级-acc)。

### 安装部署依赖（Ubuntu 26.04）

首次安装的参考环境为 **x86_64 Ubuntu 26.04、systemd、WSLg 和 AMD WSL 驱动**；其他 GPU、镜像和 32 位驱动尚未验证。

先启用 Ubuntu 的 `universe` 软件源；全新实例还需按 [Waydroid 官方 Ubuntu 安装说明](https://docs.waydro.id/usage/install-on-desktops)添加 Waydroid 软件源。安装容器、配套 Weston、镜像提取工具和会复制进 Android 的运行库：

```bash
sudo apt update
sudo apt install waydroid=1.6.3 'weston=14.0.2-*' \
  python3 coreutils systemd udev lxc iproute2 binutils e2fsprogs erofs-utils kmod procps util-linux \
  libdisplay-info3 libdrm2 libexpat1 libudev1 libzstd1 \
  libssl3t64 libgcc-s1 libstdc++6 zlib1g
```

部署脚本要求 Waydroid `1.6.3`、Weston `14.0.2` 和 Python ≥3.11。`binutils` 提供 GNU `objcopy`，`e2fsprogs` 和 `erofs-utils` 分别提供 `debugfs` 和 `dump.erofs`。

**宿主与内核**：Windows 显卡驱动需提供 WSL D3D12。使用配套的 WSL 内核和模块盘，启用 Binder、dxgkrnl 和 VKMS，核对字符设备 `/dev/dxg` 和 Wayland socket `/mnt/wslg/runtime-dir/wayland-0`。若 VKMS 编为模块，配置为随发行版启动加载。见 [WSL 内核与设备](#61-wsl-内核与设备)。

安装器通过 DRM debugfs 和设备号识别 VKMS 主节点。`plan` 显示权限变化（例如 `0660 → 0666`）；正式部署赋予发行版内用户对该虚拟显示设备的读写权限，并按它的 sysfs 父路径写入 udev 规则，设备重建后仍然生效。有多个 VKMS 设备时通过 `ACC_VKMS_CARD` 选择。

### 准备原版镜像（仅全新实例）

按 [WayDroid-ATV 20260717 发布页的 Method 1](https://github.com/WayDroid-ATV/waydroid-builds/releases/tag/20260717) 使用 Android 16 QPR2 OTA 通道，让 Waydroid 下载 GAPPS system 和 MAINLINE vendor。此方式无需将镜像复制到 `/etc/waydroid-extra/images/`。**已按此方式装好原版的实例跳过下面两条命令。**

```bash
sudo waydroid init -f -c https://waydroid-atv.github.io/ota/a16-qpr2/system -v https://waydroid-atv.github.io/ota/a16-qpr2/vendor -r lineage -s GAPPS
sudo waydroid upgrade
```

| 原始未压缩镜像 | SHA-256 |
| --- | --- |
| `system.img`（EROFS） | `582629757cb379f3e6699d1681e3358d2c6f82cf08b8ce1f1c1584e22d409aff` |
| `vendor.img`（ext 系列） | `63e002329543ef42a67cc6cfcd40655060ccdd6d00f87bbcc7510683cf07cf72` |

OTA 地址指定通道，不锁定发布日期。如果通道返回新版、镜像校验不匹配，应停止安装；可在新实例按同一发布页的 Method 2 获取 **20260717 x86_64 GAPPS system + MAINLINE vendor**，再重新校验。

以日后运行 Waydroid 的普通用户启动一次原版 Android，等桌面出现并生成 `~/.local/share/waydroid/data/system/packages.list`。回到 ACC 解压目录校验镜像和宿主库；此命令只在临时目录生成并核对文件，不写入容器：

```bash
bash deploy.sh stock-check
```

### 部署或升级 ACC

从 deploy.sh 所在目录运行以下命令。第一条只读预检会显示识别到的是原版还是已有 ACC；确认分支符合预期、保存应用进度后再运行第二条，**部署会重启图形会话**。

```bash
sudo bash deploy.sh plan
sudo bash deploy.sh
```

安装器先备份被替换的文件和配置。原版实例会从匹配的镜像生成 HWC 底座并接入宿主驱动；完整 ACC 实例走升级流程，不重新下载或初始化镜像；安装标记不全或遇到未知冲突文件时会停止。部署完成后脚本会检查驱动、系统属性、服务、设备节点和 socket。以后使用 [`sudo waydroid-acc-start`](#4-启动脚本) 启动已安装版本。

**写入确认与部署日志**

- 安装、恢复和目录迁移（`apply`）需要 WSL root 权限。未加 `sudo` 时，脚本直接在终端报错并给出重试命令，不创建日志。有权限时先列出受影响的目录和系统入口，再询问 `Continue? [y/N]`。只有输入 `y` 或 `yes` 才继续；直接回车或输入结束会取消，不创建日志。
- 确认后，普通输出和错误仍在终端实时显示。结束时打印 `SUCCESS` 或 `FAILED`、退出码和日志路径。如果提示安装已成功、只是修改报告生成失败，先检查日志再决定是否重跑。
- 每次确认的操作都在**实际调用的部署脚本旁**生成独立的 `deploy-<组件>-<时间>-<随机串>.log`，记录输出、退出码，以及受管路径最终保留的新增、修改和删除项，包括权限、链接目标和文件哈希。`verify`、`plan`、`restore-check` 等只读操作不询问、不生成部署日志。本地重建保留 `out/build/` 下已有的日志，发布时不打包。

**部署目录**： WSL 的项目文件在 `/var/lib/waydroid-acc/`：`runtime/` 放运行库，`backups/` 按组件存放备份，`logs/weston/` 放 Weston 和会话日志。Android 的驱动在只读的 `/vendor/lib64/waydroid-acc/{gles,vulkan}/`，套接字和可写缓存放在 `/data/local/tmp/waydroid-acc/`。systemd、Android HAL 等系统入口仍安装在平台查找的位置。

旧布局升级：使用运行 Waydroid 会话的普通用户进入解压后的运行包目录，由命令中的 `sudo` 单独提权。先查看迁移清单。保存工作并停止容器和图形服务后执行迁移，再按上文部署新运行包。已封存的旧快照及其引用的 release 继续保留；使用**新版**部署脚本恢复。

```bash
sudo python3 ./migrate-layout.py plan --user "$(id -un)"
sudo systemctl stop waydroid-acc-touch waydroid-container waydroid-acc-input waydroid-acc-consumer waydroid-acc-weston
sudo python3 ./migrate-layout.py apply --user "$(id -un)"
```

**保留与恢复**：备份目录名表示**恢复后的状态**。首次从原版安装时生成 `deploy.stock.<8位随机串>`，可用来恢复原版 Waydroid；从已有 ACC 升级时生成 `deploy.acc.<8位随机串>`，可用来恢复升级前的 ACC。升级通过验收后，保留原版备份和最近一次升级前的备份，宿主运行目录（release）只保留当前和上一版。旧格式 `deploy.<8位随机串>` 仍可按原路径恢复，类型按备份内容识别。

将下面两条命令中的示例目录替换为部署时打印的**同一条实际备份路径**。第一条只校验，第二条才恢复。

```bash
sudo bash ./deploy.sh restore-check "/var/lib/waydroid-acc/backups/acc/deploy.stock.XXXXXXXX"
sudo bash ./deploy.sh restore "/var/lib/waydroid-acc/backups/acc/deploy.stock.XXXXXXXX"
```

恢复成功后图形会话保持停止。部署器删除已使用的备份、已过期的升级备份和不再需要的受管 release；若恢复的是上一版 ACC，原版备份仍保留。恢复失败不会执行轮换；如发现备份不完整或校验异常，脚本会提示人工检查。

以下覆盖项是脚本本身读取的环境参数，仅对**这一条命令**传值即可。从解压后的运行包目录执行并替换示例值；后三项预检通过后，去掉末尾的 `plan` 即按同一选择安装。

| 特殊情况 | 命令 |
| --- | --- |
| 在其他目录离线校验镜像 | `ACC_IMAGES_DIR="/path/to/images" bash ./deploy.sh stock-check`。正式安装使用目标 `waydroid.cfg` 中的镜像路径。 |
| 已在 WSL root shell 内 | `ACC_SESSION_USER="username" bash ./deploy.sh plan`。填写已完成原版首次开机的普通用户名。 |
| 有多个 AMD 用户态驱动目录 | `sudo env ACC_AMD_UMD_DIR="/usr/lib/wsl/drivers/driver-folder/umd-folder" bash ./deploy.sh plan`。填写同时含 `amdxc64.so` 和 `libamdenc64.so` 的候选目录。 |
| 有多个 VKMS 设备 | `sudo env ACC_VKMS_CARD=/dev/dri/cardN bash ./deploy.sh plan`。将 `cardN` 换成选定的节点，安装器会核对其设备身份。 |

### 安装器如何接入原版镜像和 WSL 驱动

| 环节 | 从哪里来 → 到哪里去 | 为什么 |
| --- | --- | --- |
| HWC 底座 | 用只读 `debugfs` 从 `vendor.img:/lib64/hw/hwcomposer.waydroid.so` 提取。核对 SHA-256 `9908498c…` 和指令后，将文件偏移 `0x406ad` 的 `mov eax,3` 改为 `mov eax,1`（实际改变的字节在 `0x406ae`），再用 **GNU objcopy** 重写 ELF。结果必须为 `942fad47d8372ea1eb6873a8ccad0954d91592b0fc6137d8eff2f638043f1a29`，作为 `/vendor/lib64/hw/hwcomposer.vendor-base.so`。 | 让名为 default 的 gralloc 选择与 minigbm 元数据匹配的处理分支。GNU objcopy 同时重排非加载 ELF 节表，保留原 SONAME。 |
| 分配与系统 GLES | 原 vendor 的 `gralloc.minigbm.so` 用作 `gralloc.default.so`；配对 mapper 调整对 gralloc **名称**的选择，再核验输出哈希。原 system 的三份 ANGLE 库从 EROFS 只读提取为 `*_orig.so`；正常入口使用运行包，保留可选原库入口。 | HWC 相位代理、加速包装器、底座和 mapper 需成套；原 EGL 别名取自配套镜像。 |
| WSL 用户态 | `/usr/lib/wsl/lib/{libdxcore,libd3d12,libd3d12core}.so`、选中 DriverStore 里的 AMD UMD、Ubuntu 的依赖 → 分别放入 **GLES** 的 `/vendor/lib64/waydroid-acc/gles/{,mesa/,wsl_drivers/}` 与 **Vulkan** 的 `/vendor/lib64/waydroid-acc/vulkan/{,mesa/,wsl_drivers/}`；GLES 另有 EGL、Gallium 和 DRI 别名。 | shim 按自己的搜索根和驱动文件名加载。私有驱动库取自目标主机的 DriverStore，安装时复制到容器，随宿主驱动单独更新。 |
| 设备与选择器 | 在 Waydroid 的 LXC 节点表中保留已有绑定，仅补缺失的 `/dev/dxg` 和选中 VKMS card；已有整个 `/dev/dri` 的绑定时不重复加 card。首次生成配置时显式设置 `ro.hardware.egl=angle`、`ro.hardware.vulkan=pastel`、`ro.hardware.gralloc=default`、`gralloc.gbm.device=<检测到的节点>`。 | dxg 通向 Windows GPU；VKMS 是 Android 缓冲分配/显示节点。重新生成 Waydroid/LXC 配置、换镜像或设备号变化后需重新核对。 |

[镜像提取与生成](src/services/stock-bootstrap.py) · [部署与验收](scripts/deploy.sh)。更换 Windows 显卡驱动后，核对 GLES、Vulkan 两套客体目录中的驱动副本，并在目标应用中验证显示。

## 4. 启动脚本

部署后，在 WSL 中运行 `sudo waydroid-acc-start` 即可启动或重启已安装的版本。[启动脚本](src/services/waydroid-acc-start)不依赖源码目录；用 `waydroid-acc-start --help` 可查看参数。

**窗口、分辨率与输入：**

- `-w` / `--weston`：窗口模式（默认自由调整；`fix` 固定窗口；`ratio` 等比缩放）。
- `-r` / `--resolution`：Android 内容区分辨率（默认 `1920x1080`），不含 Weston 标题栏、边框或 Windows DPI 换算。
- `-m` / `--mouse`：鼠标模式（默认 `pointer`；`touch` 模拟单指与双指触控）。

参数可组合使用，顺序不限。每次执行都会重启图形会话，所选参数仅对该次会话生效。

| WSL 命令 | 显示与输入行为 |
|---|---|
| `sudo waydroid-acc-start` | 以 `1920×1080` 启动，保留 Weston 原有自由调整大小行为 |
| `sudo waydroid-acc-start -r 1600x900` | 以 `1600×900` 启动，仍可自由调整窗口 |
| `sudo waydroid-acc-start -w fix -r 1280x720` | 固定 `1280×720` 内容区，保留移动与关闭，普通拖边不改大小 |
| `sudo waydroid-acc-start --weston ratio --resolution 1280x720` | Android 保持 `1280×720`，外窗可拖动缩放；按内容原比例居中，剩余区域留黑 |
| `sudo waydroid-acc-start -m touch` | 将鼠标左键模拟为触摸（单指拖动与 `Ctrl`＋拖动双指缩放）；省略或用 `-m pointer` 保持普通鼠标 |

**`-m touch` 触摸与双指手势细则：**
- 在 Android 内容区内，左键点击和拖动模拟单指；空移、右键和滚轮（含 `Ctrl`＋滚轮）均不产生鼠标事件。
- 先按住任一 `Ctrl`，再按住左键并拖动至少 **4 个内容像素**，即以 **Android 画面中心**为对称中心触发双指缩放：一指跟随光标，另一指在对侧镜像移动（向中心拖动合拢、远离中心张开；等比窗口的黑边不计入画面）。
- 单按不拖不落指；松开 `Ctrl` 或左键即结束手势。

**分辨率与缩放限制：**
- 尺寸格式为 `宽x高`，两轴均接受 `128–8192` 的整数；比例取自 `-r`，不强制 `16:9`。
- 固定模式通过 `xdg-shell` 请求锁定普通窗口，系统强制贴靠与跨屏 DPI 取决于 WSLg；缩放时使用单个 EGL 窗口的 GL 视口而不读回图像，非原生尺寸时整帧重绘（不复用原分辨率的损伤矩形）。
- 虚拟触屏的轴范围跟随启动分辨率。共享纹理按[缓冲区布局](docs/core/FRAME-BROKER.md)校验；[快速 PNG](docs/misc/SCREENCAP.md) 使用实际抓帧宽高，与启动分辨率无关。当前版本包含自定义 Wayland 后端并关闭 Weston 顶栏。[窗口与输入验收](docs/misc/WINDOW-INPUT.md)

部署会启动一次容器以验证显示栈，成功后关闭 `waydroid-container.service` 的开机自启，不停止当前会话。下次仅打开 WSL 时，容器不会随 `multi-user.target` 拉起 Weston；需要图形界面时运行 `sudo waydroid-acc-start`。

## 5. 测试记录

### 测试环境

下表列出测试所用的宿主、容器镜像、渲染后端和 ARM64 兼容组件。

| 项目 | 实测版本或配置 |
|---|---|
| Windows | Windows 11 专业版 Insider Preview，x64，OS Build `29708.1003` |
| GPU 和 Windows 驱动 | AMD Radeon RX 7900 XTX，显示驱动 `32.0.32029.2010` |
| WSL / WSLg | WSL `3.0.5.0`，发行版运行模式 WSL 2；WSLg `1.0.79` |
| WSL 发行版 | Ubuntu `26.04.1 LTS`（Resolute Raccoon），x86_64 |
| WSL 内核 | 当前 `uname -r` 为 `7.3.4-microsoft-standard-WSL2`，`.wslconfig` 选用配套的[内核与模块盘](prebuilts/kernel/README.md)；`wsl --version` 报告的随附内核为 `6.18.58.1-1` |
| Waydroid | `1.6.3`，容器 vendor 类型 `MAINLINE` |
| Waydroid 系统镜像 | Android 16，LineageOS 23.2，`ro.lineage.version=23.2-20260717-UNOFFICIAL-WayDroidATV-waydroid_x86_64`。OTA 通道为 `a16-qpr2`，system 为 `GAPPS`，安全补丁日期为 `2026-07-01` |
| 游戏采样时的 GLES 配置 | SurfaceFlinger 报告 `D3D12 (AMD Radeon RX 7900 XTX)`、OpenGL ES 3.1、Mesa 26.0.8；嵌套 Weston 14.0.2 |
| ARM64 应用兼容配置 | 已加载 [Digitalis 转译层（CC1 + 短叶函数）](misc/digitails/README.md) 和 MuMu 的 ARM64 客体库 `/system/lib64/arm64/libnativebridge.so`。MuMu 单库需从自行安装的模拟器中提取。 |

### 性能表现

采样所用内核为 `7.2.8-microsoft-standard-WSL2`。采样条件：Android 物理输出为 1920×1080；每款游戏采集 120 秒，间隔 0.5 秒，有效前台游戏图层记录均约 119.5 秒。每款取一轮。

| 游戏（versionCode） | 平均 FPS | 1% low FPS | WSL 平均 CPU | Waydroid 工作集均值 / 峰值（GiB） |
|---|---:|---:|---:|---:|
| 碧蓝档案 (474931) | 56.62 | 13.94 | 11.01% | 4.63 / 4.69 |
| 明日方舟 (210) | 56.71 | 23.59 | 15.98% | 6.78 / 7.43 |
| Limbus Company (494) | 40.73 | 6.94 | 19.89% | 5.55 / 5.63 |

FPS 的采样点是 Android 游戏缓冲区就绪的时刻。1% low 取最慢 1% 完整帧间隔的平均耗时，再换算为 FPS。CPU 以整个 WSL 的全部虚拟核为 100%；内存为 Waydroid 容器及相关宿主服务扣除非活跃文件缓存后的估算工作集。

碧蓝档案包含进入战斗的加载：第 87 秒附近两个采样窗口降至个位数，表中未剔除。

#### 游戏运行截图

| 碧蓝档案 | 明日方舟 | Limbus Company |
|:---:|:---:|:---:|
| [![碧蓝档案 运行截图](docs/preview/BlueArchive.png)](docs/preview/BlueArchive.png) | [![明日方舟 运行截图](docs/preview/Arknights.png)](docs/preview/Arknights.png) | [![Limbus Company 运行截图](docs/preview/LimbusCompany.png)](docs/preview/LimbusCompany.png) |

## 6. 构建方法

### 仓库布局

| 目录 | 内容 |
| --- | --- |
| [src/](src/) | `acc/` 放 Android ABI 转接、GLES 和 HWC，`android/` 放平台补丁；另有 Mesa、Weston 的改动、宿主程序、工具和头文件。[启动器及服务模板](src/services/)也在这里。 |
| [scripts/](scripts/) | [构建](scripts/build.sh)和[部署](scripts/deploy.sh)入口；组件编译、代码生成、工具链准备按用途分目录。 |
| [vendor/](vendor/) · [toolchains/](toolchains/source.txt) | 上游源码归档及校验清单；编译工具的下载地址和版本。 |
| [prebuilts/](prebuilts/README.md) | ACC 构建所用的镜像配套文件，以及可独立安装的 Digitalis、KernelSU 和着色器模块 ZIP。 |
| [misc/](misc/) | 各子项目的源码、补丁和维护说明。 |
| [docs/](docs/README.md) | `core/` 解释核心实现，`misc/` 概述配套功能，`preview/` 存放运行截图。 |
| [licenses/](licenses/) | 第三方许可证原文，按组件查阅[版权索引](THIRD_PARTY_NOTICES.md)。 |

### 当前版本使用的上游源码

复现当前版本时，`scripts/build.sh` 解包仓库内的 Mesa 和 Weston 源码，再应用 [src/mesa/](src/mesa/) 和 [src/weston/](src/weston/) 中的本地文件。下表的 Git 提交用于检出上游原版、比对本地改动；实际构建输入以仓库中的源码包和覆盖文件为准。[源码包 SHA-256](vendor/SHA256SUMS) · [构建脚本](scripts/build.sh)

| 上游 | 标签与对应提交 | 本项目使用位置 |
|---|---|---|
| Mesa Dozen | `mesa-26.3.0` → `0a6fa60a` | [ICD patch series](src/mesa/dzn/patches/series) |
| Mesa | `mesa-26.0.8` → `60e95b787857afbc9a00b693b91c0d9c8923a430` | Gallium D3D12 驱动、纹理导出和同步。原始源码归档内的 Git 提交与标签一致。[上游提交](https://gitlab.freedesktop.org/mesa/mesa/-/commit/60e95b787857afbc9a00b693b91c0d9c8923a430) |
| Weston | `14.0.2` → `015b3b4d4c05da44a22349ea6e651d1a8f678c59` | 构建修改后的 `libweston-14.so.0`、`gl-renderer.so` 与私有 `wayland-backend.so`。宿主 Weston 软件包版本为 `14.0.2-5`。[上游提交](https://gitlab.freedesktop.org/wayland/weston/-/commit/015b3b4d4c05da44a22349ea6e651d1a8f678c59) |
| BLAKE3（输入 broker） | 发布版 `1.8.2`，归档中的 Git 提交 `df610ddc3b93841ffc59a87e3da659a15910eb46` | 输入 broker 的 CPU 镜像使用 32 字节摘要。构建直接编译仓库内官方 crate 的 C 与 x86-64 汇编实现，无需 Cargo、网络或运行时的 BLAKE3 动态库。归档含上游许可证。[上游提交](https://github.com/BLAKE3-team/BLAKE3/commit/df610ddc3b93841ffc59a87e3da659a15910eb46) |
| libdeflate（Android PNG 编码） | 发布版 [v1.23](https://github.com/ebiggers/libdeflate/tree/v1.23)，源码归档 SHA-256 见 [vendor 清单](vendor/SHA256SUMS) | 仅编译 x86-64 压缩和校验所需的源码，不依赖运行时共享库。[许可证](vendor/libdeflate-COPYING) |
| Microsoft DirectX-Headers | 实际编译使用 `v1.619.1` → `9e393d6d8a3b30dcc6f2806ef604ec16a27b0d7e` 对应的 Ubuntu 包 `1.619.1-1` | Mesa 的 Meson 记录显示通过 pkg-config 选中了系统头文件。Mesa 包内还保留了备用 checkout `v1.618.1`（`64c650b0c6642ab0f3cdf674e38401e02ccd2460`）。[系统版本上游提交](https://github.com/microsoft/DirectX-Headers/commit/9e393d6d8a3b30dcc6f2806ef604ec16a27b0d7e) · [归档版本上游提交](https://github.com/microsoft/DirectX-Headers/commit/64c650b0c6642ab0f3cdf674e38401e02ccd2460) |
| Wayland | `1.24.0` → `736d12ac67c20c60dc406dc49bb06be878501f86` | Android HWC 使用随仓库保存的客户端头文件，核对与 Ubuntu `libwayland-dev 1.24.0-2` 一致。客户端协议代码标注由 `wayland-scanner 1.24.0` 生成；Weston 端在构建时从本项目的 XML 生成。[上游提交](https://gitlab.freedesktop.org/wayland/wayland/-/commit/736d12ac67c20c60dc406dc49bb06be878501f86) · [共享纹理协议](src/weston/texture.xml) |
| wayland-protocols | `1.47` → `88223018d1b578d0d8869866da66d9608e05f928` | Weston 使用的标准协议集，Meson 检出的 Ubuntu 包为 `1.47-1`。[上游提交](https://gitlab.freedesktop.org/wayland/wayland-protocols/-/commit/88223018d1b578d0d8869866da66d9608e05f928) |
| Android NDK | `r27c`，包修订号 `27.2.12479018` | Android x86_64 工具链及 sysroot，包括 `platform.cpp` 使用的 ANGLE `EGL/Platform.h`。构建无独立 ANGLE 源码 checkout。[NDK 归档校验](toolchains/source.txt) |

**Android HAL 与窗口头文件。** `src/include/hardware/{hardware,gralloc,fb}.h` 和 `src/include/cutils/native_handle.h` 最初取自 AOSP GitHub 镜像的 `main` 分支，下载时没有固定提交。下表给出 AOSP `android16-qpr2-release` 中可复查的 checkout，所列示例与对应提交中的文件逐字节一致。其余兼容头包含本地裁剪；镜像版本见测试环境。

| AOSP 仓库 | 对照提交 | 已核对的仓库内文件示例 |
|---|---|---|
| `platform/hardware/libhardware` | [`67b44bb0f7d1df962e737cfe9baf716bab45792e`](https://android.googlesource.com/platform/hardware/libhardware/+/67b44bb0f7d1df962e737cfe9baf716bab45792e) | [hwcomposer.h](src/acc/hardware/hwcomposer.h)、[hwcomposer_defs.h](src/acc/hardware/hwcomposer_defs.h)、[gralloc.h](src/include/hardware/gralloc.h) |
| `platform/system/core` | [`e9d1fa3705d7fbd0ac1c942bc4c276161bfbfed1`](https://android.googlesource.com/platform/system/core/+/e9d1fa3705d7fbd0ac1c942bc4c276161bfbfed1) | [native_handle.h](src/include/cutils/native_handle.h)、[properties.h](src/include/android_stub/cutils/properties.h) |
| `platform/frameworks/native` | [`fcbde2bcff56ca1d7bec9cabf8bdca5e288bf103`](https://android.googlesource.com/platform/frameworks/native/+/fcbde2bcff56ca1d7bec9cabf8bdca5e288bf103) | [vndk/window.h](src/include/android_stub/vndk/window.h)、[nativebase.h](src/include/android_stub/nativebase/nativebase.h) |
| `platform/system/logging` | [`58dac317ea08b8f275ebd01ce864acab2de30b93`](https://android.googlesource.com/platform/system/logging/+/58dac317ea08b8f275ebd01ce864acab2de30b93) | [log.h](src/include/android_stub/log/log.h)、[log_id.h](src/include/android_stub/log/log_id.h) |

**运行环境的版本边界。** Waydroid 容器管理程序使用 `1.6.3`（上游提交 `5b7e2e71be3f6bfaaaab3b461251dacaf1ce4991`）。图形适配层在运行时加载由原版 vendor HWC 生成的 `hwcomposer.vendor-base.so`；其独立源码提交未确认，部署脚本按 SHA-256 `942fad47d8372ea1eb6873a8ccad0954d91592b0fc6137d8eff2f638043f1a29` 锁定该二进制。完整 LineageOS 镜像标识见[测试环境](#测试环境)。[Waydroid 上游提交](https://github.com/waydroid/waydroid/commit/5b7e2e71be3f6bfaaaab3b461251dacaf1ce4991) · [HAL 加载入口](src/acc/adapter.c) · [部署校验](scripts/deploy.sh)

参考 WSL 内核使用 `ZoeHao2026/wsl-kernel-7.2.8` 标签 `v7.3.4-wsl-kernel.2`，checkout `d090400775412415b0fbcd02433519b88321fff9`。其基底为 Linux stable `v7.3.4`，移植的 Microsoft WSL 改动来自 `linux-msft-wsl-6.18.58.1`（`a989171929bed4ea681be8d77333845ce1c1732a`）。[内核移植仓库及版本说明](https://github.com/ZoeHao2026/wsl-kernel-7.2.8/tree/d090400775412415b0fbcd02433519b88321fff9) · [Microsoft WSL 内核提交](https://github.com/microsoft/WSL2-Linux-Kernel/commit/a989171929bed4ea681be8d77333845ce1c1732a)

### 6.1 WSL 内核与设备

`scripts/build.sh` 编译用户态组件。离屏 GPU 测试需要可用的 WSL D3D12 设备；启动完整 Waydroid 还需要 Binder、图形缓冲区、容器网络和镜像挂载支持。下表列出复现参考配置时应核对的内核选项。`=y` 表示内建，`=m` 表示按模块提供。

| 用途 | 测试内核的配置 | 验证点 |
|---|---|---|
| 宿主 GPU 通道 | `CONFIG_HYPERV=y`、`CONFIG_HYPERV_VMBUS=y`、`CONFIG_DXGKRNL=y` | WSL 和容器均可访问 `/dev/dxg`，WSL 提供 `/usr/lib/wsl/lib/libd3d12.so` 和 `libdxcore.so` |
| Android IPC 和共享内存 | `CONFIG_ANDROID_BINDER_IPC=y`、`CONFIG_ANDROID_BINDERFS=y`、`CONFIG_MEMFD_CREATE=y` | `/dev/binderfs` 提供 Binder 设备，容器映射出 `/dev/binder`、`/dev/hwbinder` 和 `/dev/vndbinder` |
| 图形缓冲区与同步 | `CONFIG_DMA_SHARED_BUFFER=y`、`CONFIG_DMABUF_HEAPS=y`、`CONFIG_DMABUF_HEAPS_SYSTEM=y`、`CONFIG_SYNC_FILE=y` | `/dev/dma_heap/system` 存在，可分配系统内存缓冲区 |
| 本镜像使用的 DRM 设备 | `CONFIG_DRM=y`、`CONFIG_DRM_VKMS=m`、`CONFIG_DRM_VGEM=m` | 参考配置加载 `vkms` 和 `vgem`。`gralloc.gbm.device` 指向 VKMS 的 `/dev/dri/card1`，`renderD128` 属于 VGEM；实际 GPU 渲染经 `/dev/dxg` |
| 虚拟多点触屏 | `CONFIG_INPUT=y`、`CONFIG_INPUT_EVDEV=m`、`CONFIG_INPUT_UINPUT=m`（亦可内建） | 模块须匹配当前内核，由触屏服务按需加载，不用写 modules-load.d |
| Android 镜像和可写层 | `CONFIG_BLK_DEV_LOOP=y`、`CONFIG_EROFS_FS=m`、`CONFIG_EXT4_FS=y`、`CONFIG_OVERLAY_FS=y` | 当前 system 镜像使用 EROFS，vendor 使用 ext4，运行时挂载可写 overlay |
| LXC 和容器网络 | `CONFIG_NAMESPACES=y`，启用 `UTS_NS`、`IPC_NS`、`USER_NS`、`PID_NS`、`NET_NS`；`CONFIG_CGROUPS=y`、`CONFIG_CGROUP_BPF=y`、`CONFIG_VETH=y`、`CONFIG_BRIDGE=m`、`CONFIG_BRIDGE_NETFILTER=m`、`CONFIG_NF_CONNTRACK=y`、`CONFIG_NF_NAT=y` | 参考配置使用 cgroup v2 和 `waydroid0` 网桥 |

自定义内核需保留 WSL 的 Hyper-V 与 dxgkrnl 支持，模块 VHDX 应与启动内核版本匹配。Windows 用户目录的 `.wslconfig` 可在 `[wsl2]` 下通过 `kernel` 和 `kernelModules` 选择这两份文件。使用 ftrace / uprobes 做分段采样时，另需 `CONFIG_FTRACE=y` 和 `CONFIG_UPROBE_EVENTS=y`。[微软 WSL 内核构建说明](https://github.com/microsoft/WSL2-Linux-Kernel#build-instructions) · [WSL 自定义内核配置](https://learn.microsoft.com/en-us/windows/wsl/wsl-config)

可在 WSL 内核对当前配置和设备。`/proc/config.gz` 由 `CONFIG_IKCONFIG_PROC` 提供。

```bash
uname -r
zgrep -E '^CONFIG_(DXGKRNL|ANDROID_BINDER_IPC|ANDROID_BINDERFS|DMABUF_HEAPS_SYSTEM|SYNC_FILE|DRM_VKMS|DRM_VGEM|EROFS_FS)=' /proc/config.gz
ls -l /dev/dxg /dev/dma_heap/system /dev/binderfs /dev/dri
```

### 6.2 Ubuntu 26.04 LTS 编译依赖

在 x86_64 Ubuntu 的 Bash 中安装宿主编译器、Mesa/Weston 的构建工具和开发包。`directx-headers-dev` 来自 Ubuntu 的 `universe` 组件，`libwayland-bin` 提供 `wayland-scanner`。Android 侧使用构建脚本准备的 NDK r27c（27.2.12479018）。[Ubuntu DirectX-Headers 软件包](https://packages.ubuntu.com/source/resolute/directx-headers) · [构建脚本](scripts/build.sh)

```bash
sudo apt update
sudo apt install git-lfs build-essential binutils meson ninja-build pkgconf bison flex \
  python3 python3-mako python3-packaging python3-yaml directx-headers-dev \
  curl ca-certificates unzip git xz-utils libdrm-dev libelf-dev libexpat1-dev zlib1g-dev libzstd-dev libdisplay-info-dev \
  libwayland-bin libwayland-dev wayland-protocols libudev-dev libinput-dev \
  libevdev-dev libxkbcommon-dev libxcb1-dev libpixman-1-dev libgbm-dev \
  libegl-dev libgl-dev libgles-dev libpng-dev libcairo2-dev libpango1.0-dev \
  libfontconfig-dev libglib2.0-dev liblcms2-dev libssl-dev libsystemd0
```

### 6.3 编译与验证

在 WSL 的仓库根目录执行（Git 克隆需取回真实的 LFS 文件）：

```bash
git lfs pull --include="vendor/**,prebuilts/acc/**"
JOBS=4 bash scripts/build.sh
```

1. 脚本先检查 Ubuntu 编译依赖，一次列出缺失的软件包，不自动执行 `apt install`。
2. 按 [toolchains/source.txt](toolchains/source.txt) 下载 Linux x86_64 版 NDK r27c 和 glslang，核对 SHA-256 后解包到 `toolchains/installed/`。已就绪的版本直接复用；已下载但尚未解包的归档从 `toolchains/.downloads/` 读取。无需手动运行 sdkmanager。NDK 中存在仅大小写不同的 Linux 头文件。在区分大小写的文件系统中直接解包；若仓库位于不区分大小写的 Windows 挂载盘，脚本将 NDK 解包到该检出专用的 WSL 用户缓存，并在同一 `toolchains/installed/` 入口建立链接，避免头文件互相覆盖。
3. 编译输出为 **`out/build/`**。其中 `runtime/` 包含新编译的 Android 驱动、Weston 模块、宿主工具及服务模板；`host/` 是与发行版配套的独立 EGL/Gallium。两份宿主库以及匹配镜像的 SurfaceFlinger、libgui、私有 HWUI 共五项，作为固定输入归入 [prebuilts/acc/waydroid-x86_64-qpr2/](prebuilts/acc/waydroid-x86_64-qpr2/)，解包后按清单逐文件校验。另编平台组件见[平台构建说明](docs/core/RELEASE.md)。
4. 所有环境都校验产物清单。探测到匹配且正在运行的 Waydroid、WSLg 和 D3D12 设备后，再运行[共享纹理离屏像素检查](src/tools/check-shared-texture.c)。环境不支持会打印跳过原因；测试本身失败则终止，不进入部署。
5. 交互终端最后询问是否部署，只有明确输入 `y` 或 `yes` 才通过 sudo 调用部署器并传入 `out/build` 的绝对路径；部署器随后列出修改范围，第二次确认后才写入。回车、非交互构建或 `--no-deploy` 均只生成产物。

### 6.4 部署编译产物

发行包和本地编译使用[同一个部署器](scripts/deploy.sh)。默认产物目录是**执行命令时的工作目录**，不是脚本所在目录。从仓库根目录运行时，显式传入 `out/build`：

```bash
bash scripts/deploy.sh verify out/build       # 只核对文件，无需 Waydroid
sudo bash scripts/deploy.sh plan out/build    # 检查目标并显示安装分支，不重启
sudo bash scripts/deploy.sh out/build         # 执行部署，会重启图形会话
# 等价：cd out/build && sudo bash deploy.sh
```

将整个 `out/build/` 复制到目标 WSL 发行版即可离线部署。安装器读取参数指定的产物目录，省略时使用当前工作目录。原版初始化、升级和备份恢复见[部署流程](#3-部署流程)。

## 7. 查看日志

**容器或窗口没有启动**：在 WSL 中以启动 Waydroid 的用户执行。先看本次 WSL 启动以来的服务日志，再看 Weston 和 Android 会话各自的输出。

```bash
sudo journalctl -b -n 100 --no-pager -u waydroid-container -u waydroid-acc-weston \
    -u waydroid-acc-input -u waydroid-acc-consumer -u waydroid-acc-touch
tail -n 100 /var/lib/waydroid-acc/logs/weston/weston.log      # 嵌套 Weston：后端、渲染器和窗口
tail -n 100 /var/lib/waydroid-acc/logs/weston/wd_session.log  # waydroid-acc-start 启动的用户会话
sudo waydroid log -n 100                   # Waydroid 自身的管理日志
```

**Android 已启动，但界面异常或应用闪退**：在 WSL 中查看容器的 logcat。第一条实时跟踪图形相关标签，复现问题后按 `Ctrl+C`；第二条直接导出已有的崩溃记录，即使应用进程已退出也可使用。

```bash
sudo waydroid shell -- logcat -v threadtime SurfaceFlinger:V DZNWSI:V d3d12shim:V d3d12ldr:V '*:S'
sudo waydroid shell -- logcat -b crash -v threadtime -d > waydroid-crash.log
```

也可以在 Windows 中通过[已授权的 ADB 转发](docs/misc/ADB.md)查看完整的 Android 日志：

```powershell
adb connect 127.0.0.1:15555
adb -s 127.0.0.1:15555 logcat -v threadtime
```

## 开源许可证

本项目的原创部分采用 [GNU 通用公共许可证第 3 版](LICENSE)，或由你选择任何后续版本（`GPL-3.0-or-later`）。第三方组件保留各自的许可证和版权声明，见[第三方许可清单](THIRD_PARTY_NOTICES.md)。
