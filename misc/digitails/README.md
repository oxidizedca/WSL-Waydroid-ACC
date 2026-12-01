# Digitalis 转译器补丁：CC1 + 短叶函数

[模块概览](../../docs/misc/DIGITALIS.md) · [部署说明](../../prebuilts/digitails/README.md) · [English](#english)

这四份补丁针对 Digitalis 的 ARM64 → x86_64 Lite 转译器，源码基点为 Android 16 分支 `frameworks/libs/binary_translation` 提交 `8a2c30cb5383f89f8175eacc06ab1065ab7c5b6f`。请按编号顺序应用：依次应用目录中的 0001、0002、0003 和 0004。

## 1. [CC1：合并整数比较和条件分支](patches/0001-cc1.patch)

- **匹配模式**：同一 **4 KiB 页**内的三条连续指令——`CMP Wn, Wm`、向前的条件分支（`EQ/NE/CS/CC`）以及立即数 `SUBS`。
- **优化逻辑**：当条件分支不跳转（顺序直落）时，紧接着的 `SUBS` 会覆写 ARM 条件标志（NZCV），因此无需先写回 `CMP` 产生的标志；当分支跳转时，转译器仍会在离开当前代码段前保存比较结果。
- **安全边界**：直落路径上的减法照常执行，其余比较或分支指令保持原有的转译方式。

## 2. [短叶函数：把简单的直接调用合进调用方](patches/0002-short-leaf.patch)

- **匹配条件**：目标函数已经转译完成，整个函数体位于同一 **4 KiB 页**内，由 **1–8 条**受支持的加载、整数运算或位运算指令组成，并以 `RET X30` 结束。每个转译区域最多合并一次直接调用（`BL`）。
- **优化逻辑**：Lite 将短函数体直接生成在调用方的代码区中，省去调用和返回时各经过一次转译器调度的开销。
- **回退与信号**：若被调函数的转译缓存入口发生变化，或进入时已有待处理信号，则退回常规调用路径；从内联体返回调用方前仍会执行信号检查。间接调用或含嵌套调用的函数不参与内联。

## 3. [地址算术短叶](patches/0003-address-arithmetic-leaf.patch)

只在同页内识别完整的 `SXTW → MADD → ADD #imm → RET X30` 地址计算链，并验证寄存器依赖；复用短叶机制的目标保护和信号检查，不把任意乘加视作可内联。

## 4. [保留已在 RCX 内的移位计数](patches/0004-lsrv-rcx.patch)

64 位 `LSRV` 的计数已在 RCX、结果不占 RCX 时，直接使用 x86 的 CL 移位，不再把 RCX 压栈后恢复。32 位及别名冲突走原路径。

---

<a id="english"></a>

# Digitalis translator patches: CC1 + short leaf functions

[Overview](../../docs/misc/DIGITALIS.md#english) · [Installation](../../prebuilts/digitails/README.md#english)

These patches target the Digitalis ARM64-to-x86_64 Lite translator in `frameworks/libs/binary_translation` at Android 16 commit `8a2c30cb5383f89f8175eacc06ab1065ab7c5b6f`. Apply all four in numeric order, 0001 through 0004.

## 1. [CC1: combine an integer comparison and conditional branch](patches/0001-cc1.patch)

- **Pattern**: Three consecutive instructions within one **4 KiB page**: `CMP Wn, Wm`, a forward conditional branch (`EQ/NE/CS/CC`) and an immediate `SUBS`.
- **Optimization**: On fall-through, the `SUBS` immediately overwrites the ARM condition flags (NZCV), eliding the prior flag writeback; on a taken branch, the translator still saves the flags before exiting the region.
- **Boundary**: The subtraction always executes on fall-through, and all other compare/branch forms keep their standard translation.

## 2. [Short leaf functions: fold a simple direct call into its caller](patches/0002-short-leaf.patch)

- **Eligibility**: An already translated callee fitting within one **4 KiB page**, made of **1–8** supported load, integer arithmetic or bitwise instructions ending in `RET X30`. At most one direct `BL` is folded per translated region.
- **Optimization**: Lite emits the callee body inline inside the caller, removing dispatcher round trips on call and return.
- **Fallback and signals**: If the callee’s translation-cache entry changes or a signal is pending on entry, execution takes the regular path; signal checks still run at the return boundary. Indirect calls and functions with nested calls are excluded.

## 3. [Address-arithmetic leaves](patches/0003-address-arithmetic-leaf.patch)

Recognize a complete same-page `SXTW → MADD → ADD #imm → RET X30` address chain with matching operand dependencies; reuse the existing target guard and signal checks.

## 4. [Keep the shift count in RCX](patches/0004-lsrv-rcx.patch)

For 64-bit LSRV only, if the count already occupies RCX and the destination does not alias it, shift directly by CL instead of spilling and restoring RCX. Other cases use the original sequence.
