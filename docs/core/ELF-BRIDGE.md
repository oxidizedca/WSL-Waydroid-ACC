# Android 进程内的 glibc 加载器

[模块地图](../README.md) · [English](#english)

## 上游基准

Android 16 x86_64 的动态链接器使用 Bionic ABI，而 WSL 提供的 DXCore、D3D12、显卡用户态驱动（UMD）和 Mesa 均按 glibc ABI 编译。

## 修改原因

图形库需要在 Android 调用者的地址空间内直接解析依赖库、符号和线程局部存储（TLS），才能就地执行 GPU 绘制调用，避免额外跨进程通信。

## 修改内容

- **ELF 映射与 ABI 适配**：加载器在 Bionic 进程内映射 glibc ELF 段，递归解析依赖、完成重定位并初始化客体 TLS。ABI 完全一致的调用（例如 `memset`）直接转交 Bionic；涉及寄存器上下文切换、x87 80 位扩展精度或格式化变参时，由对应适配器完成转换。
- **只读页跨进程共享**：加载器对 `amdxc64.so`、`libcrypto.so.3`、`libstdc++.so.6` 和 `libgallium-26.0.8.so` 的指定构建核对 GNU Build ID、段布局和重定位条件。匹配的非可写段通过文件映射共享物理页；可写数据段和客体 TLS 仍分别保持进程或线程级隔离。
- **解析资源回收**：所有库解析与重定位完成后，及时释放临时映射和文件描述符。

源码入口：[loader](../../src/acc/loader_so.c) · [guest context](../../src/acc/guest-context/) · [x87](../../src/acc/guest-x87/)

## 仍然存在的问题

适配覆盖范围取决于具体显卡驱动构建实际导入的 glibc 符号。即使符号名相同，不同版本驱动仍可能假定不同的参数布局、错误码语义或结构体定义。

## 后续改进方向

在为新的共享库开启跨进程只读页共享前，先核对其 GNU Build ID、页对齐和重定位类型；并同时以多进程去重物理页和整栈工作集两套指标评估收益。

---

<a id="english"></a>

# In-process glibc loader

[Module map](../README.md#english)

## Upstream baseline

Android 16 x86_64 uses Bionic’s dynamic linker and ABI, whereas WSL’s DXCore, D3D12, graphics user-mode drivers and Mesa libraries target the glibc ABI.

## Why change it?

Direct GPU rendering inside the Android caller’s address space requires those Linux libraries’ dependencies, symbols and thread-local storage (TLS) to resolve in-process.

## What changed?

- **ELF mapping and ABI bridges**: The loader maps glibc ELF segments, resolves dependencies and relocations, and sets up guest TLS. ABI-compatible functions (such as `memset`) forward directly to Bionic; calls involving register-context switching, x87 extended precision or variadic formatting arguments use dedicated adapters.
- **Cross-process read-only page sharing**: For specific builds of `amdxc64.so`, `libcrypto.so.3`, `libstdc++.so.6` and `libgallium-26.0.8.so`, the loader checks the GNU build ID, segment layout and relocation constraints. File-backed mappings let Android processes share the non-writable pages. Writable data and guest TLS retain per-process and per-thread isolation.
- **Cleanup**: Temporary parser mappings and file descriptors are released once loading completes.

Source entry points: [loader](../../src/acc/loader_so.c) · [guest context](../../src/acc/guest-context/) · [x87](../../src/acc/guest-x87/)

## Remaining limitations

Coverage depends on the glibc ABI imported by each driver build. A familiar symbol name may still assume different argument, error-code or struct conventions.

## Next steps

Before sharing another library, validate its GNU build ID, page alignment and relocations, and measure both unique physical pages and the whole-stack working set.
