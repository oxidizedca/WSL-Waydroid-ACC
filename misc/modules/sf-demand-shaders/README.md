# SurfaceFlinger 按需编译着色器

[模块概览](../../../docs/misc/SF-PREWARM.md) · [English](#english)

[KernelSU 安装包（0.1 alpha）](../../../prebuilts/kernelsu/modules/waydroid-acc-sf-demand-shaders-0.1.zip) · [KernelSU 部署说明](../../../prebuilts/kernelsu/README.md)

[system.prop](system.prop) 设置非持久属性 `service.sf.prime_shader_cache=false`，让 SurfaceFlinger 跳过开机着色器预热、改为在首次使用时按需编译。未预热的组合在首次使用时编译，可能延长首次转场。

## 先核对目标

[customize.sh](customize.sh) 在安装时严格校验以下条件（参考环境为 Android 16、KernelSU `3.3.1`）：

| 校验项 | 要求值 |
|---|---|
| `ro.product.vendor.device` | `waydroid_x86_64` |
| Android SDK | `36` |
| `/system/bin/surfaceflinger` SHA-256 | `2604ff0aa99db34e25c7f40a2ffa2532e4ded00ef689e313f0d57cf8bd2a6080` |

> [!WARNING]
> **更换系统镜像或 SurfaceFlinger 二进制前请先禁用本模块**：以上检查仅在安装 ZIP 时执行，每次开机启用现有模块时不会重跑。

此模块校验的是上述原版 SF，和 [ACC 预编译的 SF](../../../prebuilts/acc/waydroid-x86_64-qpr2/files.sha256) 哈希不同，不能直接安装到该 ACC 版本。

## 安装、验证与恢复

1. **安装/启用**：在 KernelSU 管理器中安装 ZIP 或启用模块，保存应用进度后完整重启 **Waydroid 容器**。
2. **核验配置与内存**：
   - 在 Android shell 执行 `getprop service.sf.prime_shader_cache`，启用后应返回 `false`。
   - 若要对照内存，需在相同分辨率和转场步骤后于同一桌面状态执行 `dumpsys meminfo surfaceflinger` 对比 PSS；首次转场帧时应单独测量。
3. **恢复默认**：在管理器中禁用或卸载模块并完整重启容器；在参考镜像上该属性恢复为空，SurfaceFlinger 恢复默认预热策略。

## 从源码打包

在当前目录使用 WSL Bash 与 Python 3 执行（显式列出根目录三个模块文件，使本 README 留在源码目录）：

```bash
mkdir -p ../../../out/modules
python3 -m zipfile -c ../../../out/modules/waydroid-acc-sf-demand-shaders-0.1.zip module.prop system.prop customize.sh
python3 -m zipfile -t ../../../out/modules/waydroid-acc-sf-demand-shaders-0.1.zip
```

---

<a id="english"></a>

# SurfaceFlinger on-demand shaders

[Overview](../../../docs/misc/SF-PREWARM.md#english) · [KernelSU ZIP](../../../prebuilts/kernelsu/modules/waydroid-acc-sf-demand-shaders-0.1.zip) · [KernelSU setup](../../../prebuilts/kernelsu/README.md#english)

[system.prop](system.prop) sets the nonpersistent property `service.sf.prime_shader_cache=false`, deferring SurfaceFlinger shader compilation from boot to first use. A transition that first uses a shader combination may wait for its compilation.

## Compatibility checks

[customize.sh](customize.sh) verifies at install time (reference setup: Android 16, KernelSU `3.3.1`):
- `ro.product.vendor.device=waydroid_x86_64`, SDK `36`
- `/system/bin/surfaceflinger` SHA-256: `2604ff0aa99db34e25c7f40a2ffa2532e4ded00ef689e313f0d57cf8bd2a6080`

> [!WARNING]
> **Disable before changing the system image or SF binary**: compatibility checks run only during module installation, not on subsequent boots.

The ZIP targets the stock SF hash above, not the [prebuilt ACC SF](../../../prebuilts/acc/waydroid-x86_64-qpr2/files.sha256); the installer rejects the latter.

## Install, verify and rebuild

1. Install the ZIP (or enable the module) in KernelSU Manager, save app state, and fully restart the **Waydroid container**.
2. Run `getprop service.sf.prime_shader_cache` in an Android shell and expect `false`. To compare memory, repeat identical transitions at the same resolution and run `dumpsys meminfo surfaceflinger` in the same Home state; measure first-transition frame time separately.
3. Disable or uninstall in Manager and restart the container to restore the image default policy (empty property).
4. To repackage from this directory, run the Python `zipfile` commands above to bundle [module.prop](module.prop), [system.prop](system.prop) and [customize.sh](customize.sh).
