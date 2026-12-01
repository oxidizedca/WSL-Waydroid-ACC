# Digitalis：ARM64 应用转译

[模块地图](../README.md) · [English](#english) · [补丁说明](../../misc/digitails/README.md) · [部署说明](../../prebuilts/digitails/README.md)

## 上游基准

Digitalis（Android 16 分支 `frameworks/libs/binary_translation@8a2c30cb5383f89f8175eacc06ab1065ab7c5b6f`）负责在 x86_64 Android 上将 ARM64 指令转译为 x86_64 执行。

## 修改原因

在 Unity 游戏主线程（`UnityMain`）等热点代码中，紧邻条件分支的比较指令以及频繁调用的极短叶子函数会反复触发条件标志写回和转译器调度开销；在语义可证明安全的基本块中，可以直接消去这些多余步骤。

## 修改内容

- **CC1 条件标志消除**：识别同一 4 KiB 页内的 `CMP Wn, Wm` + 向前条件分支 + 立即数 `SUBS` 模式，在顺序直落分支上省略多余的 ARM NZCV 标志写回（跳转分支则在离开前正常保存）。
- **短叶函数内联**：对满足条件的同页直接调用（`BL`，1–8 条受支持指令并以 `RET X30` 结束），将函数体直接内联编入调用方，省去一次往返转译器调度的开销。
- **地址与移位**：识别受限的地址算术短叶，并在 64 位 LSRV 计数已在 RCX 时避免重复保存；[四份补丁及边界](../../misc/digitails/README.md)。
- **独立部署方式**：Digitalis 通过单独的 Waydroid overlay 安装，不包含在基础图形运行包中；配合从个人安装的 MuMu 模拟器提取的 ARM64 客体库 `/system/lib64/arm64/libnativebridge.so`，已支持运行《明日方舟》《碧蓝档案》与《Limbus Company》。

Digitalis 执行 ARM64 指令；客体库提供 ARM64 代码通过 `dlopen("libnativebridge.so")` 查找的接口。《明日方舟》的缺库样本中该调用返回空，随后 ART 的 NativeBridgeError 路径崩溃；提供单库后能解析并启动。

## 仍然存在的问题

- 内联范围受 4 KiB 页边界、支持指令集以及异步信号检查语义限制。
- 《明日方舟》和《Limbus Company》的启动/加载等待时间仍然较长；加载期耗时与战斗期帧率需要分开评估。

## 后续改进方向

- 先按库内偏移对齐原生 ARM64 与转译后的性能热点，再挑选值得扩展的加载或调用模式。
- 扩大指令模式匹配前，需严格验证带标签指针地址（tagged address）、跨页缺页异常和异步信号投递；性能对比时应区分普通慢帧与关卡/波次切换停顿。
- 考察从对象头到类型表的依赖加载（dependent load）时，应同时测试集中与分散的数据地址；评估文件预读收益时需区分冷盘、进程首次进入和页已驻留，只有位于关键路径上的缺页等待才能通过预读缩短。

---

<a id="english"></a>

# Digitalis ARM64 application translation

[Module map](../README.md#english) · [Patch details](../../misc/digitails/README.md#english) · [Installation](../../prebuilts/digitails/README.md#english)

## Upstream baseline

Digitalis for Android 16 (`frameworks/libs/binary_translation@8a2c30cb5383f89f8175eacc06ab1065ab7c5b6f`) translates ARM64 code to execute on x86_64.

## Why change it?

In hotspots such as `UnityMain`, compare-and-branch sequences and frequent short leaf calls repeatedly materialize condition flags or enter the translator dispatcher. Within provably safe basic blocks, that overhead can be elided.

## What changed?

- **CC1 flag elision**: Matches `CMP Wn, Wm`, a forward conditional branch and an immediate `SUBS` within one 4 KiB page, skipping redundant ARM NZCV flag materialization on fall-through (while preserving flags on taken branches).
- **Short-leaf folding**: Folds eligible same-page direct calls (`BL` to 1–8 supported instructions ending in `RET X30`) directly into the caller’s translated region, avoiding dispatcher round trips.
- **Address and shift codegen:** Recognize bounded address-arithmetic leaves and avoid a redundant RCX spill on eligible 64-bit LSRV operations. [All four patches](../../misc/digitails/README.md#english).
- **Standalone integration**: Installs separately via the Waydroid overlay (outside the graphics runtime package). Paired with MuMu’s ARM64 guest `/system/lib64/arm64/libnativebridge.so`, it runs *Arknights*, *Blue Archive* and *Limbus Company*.

Digitalis translates ARM64 instructions; the guest library provides the interface requested by ARM64-side `dlopen("libnativebridge.so")`. In the Arknights comparison, guest loading returned null before an ART NativeBridgeError crash; providing the guest library allowed resolution and startup.

## Remaining limitations

- Inlining is bounded by 4 KiB page boundaries, supported opcodes and signal-delivery semantics.
- *Arknights* and *Limbus Company* still exhibit long loading waits; loading time and combat frame pacing must be measured separately.

## Next steps

- Align native and translated hotspots by library offset before expanding load or call patterns.
- Validate tagged addresses, cross-page faults and asynchronous signals before widening matches, and separate ordinary slow frames from wave-transition pauses.
- Benchmark dependent loads (object header to type table) on both clustered and scattered addresses, and evaluate prefetch separately for cold storage, first entry and resident pages (only critical-path page-in waits reduce load time).
