/* Generated GLES dispatch trampolines. */
.text
.p2align 4
.globl glAcquireKeyedMutexWin32EXT
.type glAcquireKeyedMutexWin32EXT, @function
glAcquireKeyedMutexWin32EXT:
	jmp *slot_glAcquireKeyedMutexWin32EXT(%rip)
lazy_glAcquireKeyedMutexWin32EXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glAcquireKeyedMutexWin32EXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glAcquireKeyedMutexWin32EXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glAcquireKeyedMutexWin32EXT, .-glAcquireKeyedMutexWin32EXT
.p2align 4
.globl glActiveShaderProgram
.type glActiveShaderProgram, @function
glActiveShaderProgram:
	jmp *slot_glActiveShaderProgram(%rip)
lazy_glActiveShaderProgram:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glActiveShaderProgram(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glActiveShaderProgram(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glActiveShaderProgram, .-glActiveShaderProgram
.p2align 4
.globl glActiveShaderProgramEXT
.type glActiveShaderProgramEXT, @function
glActiveShaderProgramEXT:
	jmp *slot_glActiveShaderProgramEXT(%rip)
lazy_glActiveShaderProgramEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glActiveShaderProgramEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glActiveShaderProgramEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glActiveShaderProgramEXT, .-glActiveShaderProgramEXT
.p2align 4
.globl glAlphaFuncQCOM
.type glAlphaFuncQCOM, @function
glAlphaFuncQCOM:
	jmp *slot_glAlphaFuncQCOM(%rip)
lazy_glAlphaFuncQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glAlphaFuncQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glAlphaFuncQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glAlphaFuncQCOM, .-glAlphaFuncQCOM
.p2align 4
.globl glApplyFramebufferAttachmentCMAAINTEL
.type glApplyFramebufferAttachmentCMAAINTEL, @function
glApplyFramebufferAttachmentCMAAINTEL:
	jmp *slot_glApplyFramebufferAttachmentCMAAINTEL(%rip)
lazy_glApplyFramebufferAttachmentCMAAINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glApplyFramebufferAttachmentCMAAINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glApplyFramebufferAttachmentCMAAINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glApplyFramebufferAttachmentCMAAINTEL, .-glApplyFramebufferAttachmentCMAAINTEL
.p2align 4
.globl glBeginConditionalRenderNV
.type glBeginConditionalRenderNV, @function
glBeginConditionalRenderNV:
	jmp *slot_glBeginConditionalRenderNV(%rip)
lazy_glBeginConditionalRenderNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBeginConditionalRenderNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBeginConditionalRenderNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBeginConditionalRenderNV, .-glBeginConditionalRenderNV
.p2align 4
.globl glBeginPerfMonitorAMD
.type glBeginPerfMonitorAMD, @function
glBeginPerfMonitorAMD:
	jmp *slot_glBeginPerfMonitorAMD(%rip)
lazy_glBeginPerfMonitorAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBeginPerfMonitorAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBeginPerfMonitorAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBeginPerfMonitorAMD, .-glBeginPerfMonitorAMD
.p2align 4
.globl glBeginPerfQueryINTEL
.type glBeginPerfQueryINTEL, @function
glBeginPerfQueryINTEL:
	jmp *slot_glBeginPerfQueryINTEL(%rip)
lazy_glBeginPerfQueryINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBeginPerfQueryINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBeginPerfQueryINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBeginPerfQueryINTEL, .-glBeginPerfQueryINTEL
.p2align 4
.globl glBeginQueryEXT
.type glBeginQueryEXT, @function
glBeginQueryEXT:
	jmp *slot_glBeginQueryEXT(%rip)
lazy_glBeginQueryEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBeginQueryEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBeginQueryEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBeginQueryEXT, .-glBeginQueryEXT
.p2align 4
.globl glBindFragDataLocationEXT
.type glBindFragDataLocationEXT, @function
glBindFragDataLocationEXT:
	jmp *slot_glBindFragDataLocationEXT(%rip)
lazy_glBindFragDataLocationEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindFragDataLocationEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindFragDataLocationEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindFragDataLocationEXT, .-glBindFragDataLocationEXT
.p2align 4
.globl glBindFragDataLocationIndexedEXT
.type glBindFragDataLocationIndexedEXT, @function
glBindFragDataLocationIndexedEXT:
	jmp *slot_glBindFragDataLocationIndexedEXT(%rip)
lazy_glBindFragDataLocationIndexedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindFragDataLocationIndexedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindFragDataLocationIndexedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindFragDataLocationIndexedEXT, .-glBindFragDataLocationIndexedEXT
.p2align 4
.globl glBindImageTexture
.type glBindImageTexture, @function
glBindImageTexture:
	jmp *slot_glBindImageTexture(%rip)
lazy_glBindImageTexture:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindImageTexture(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindImageTexture(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindImageTexture, .-glBindImageTexture
.p2align 4
.globl glBindProgramPipeline
.type glBindProgramPipeline, @function
glBindProgramPipeline:
	jmp *slot_glBindProgramPipeline(%rip)
lazy_glBindProgramPipeline:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindProgramPipeline(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindProgramPipeline(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindProgramPipeline, .-glBindProgramPipeline
.p2align 4
.globl glBindProgramPipelineEXT
.type glBindProgramPipelineEXT, @function
glBindProgramPipelineEXT:
	jmp *slot_glBindProgramPipelineEXT(%rip)
lazy_glBindProgramPipelineEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindProgramPipelineEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindProgramPipelineEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindProgramPipelineEXT, .-glBindProgramPipelineEXT
.p2align 4
.globl glBindVertexArrayOES
.type glBindVertexArrayOES, @function
glBindVertexArrayOES:
	jmp *slot_glBindVertexArrayOES(%rip)
lazy_glBindVertexArrayOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindVertexArrayOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindVertexArrayOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindVertexArrayOES, .-glBindVertexArrayOES
.p2align 4
.globl glBindVertexBuffer
.type glBindVertexBuffer, @function
glBindVertexBuffer:
	jmp *slot_glBindVertexBuffer(%rip)
lazy_glBindVertexBuffer:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBindVertexBuffer(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBindVertexBuffer(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBindVertexBuffer, .-glBindVertexBuffer
.p2align 4
.globl glBlendBarrier
.type glBlendBarrier, @function
glBlendBarrier:
	jmp *slot_glBlendBarrier(%rip)
lazy_glBlendBarrier:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendBarrier(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendBarrier(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendBarrier, .-glBlendBarrier
.p2align 4
.globl glBlendBarrierKHR
.type glBlendBarrierKHR, @function
glBlendBarrierKHR:
	jmp *slot_glBlendBarrierKHR(%rip)
lazy_glBlendBarrierKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendBarrierKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendBarrierKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendBarrierKHR, .-glBlendBarrierKHR
.p2align 4
.globl glBlendBarrierNV
.type glBlendBarrierNV, @function
glBlendBarrierNV:
	jmp *slot_glBlendBarrierNV(%rip)
lazy_glBlendBarrierNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendBarrierNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendBarrierNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendBarrierNV, .-glBlendBarrierNV
.p2align 4
.globl glBlendEquationSeparatei
.type glBlendEquationSeparatei, @function
glBlendEquationSeparatei:
	jmp *slot_glBlendEquationSeparatei(%rip)
lazy_glBlendEquationSeparatei:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendEquationSeparatei(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendEquationSeparatei(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendEquationSeparatei, .-glBlendEquationSeparatei
.p2align 4
.globl glBlendEquationSeparateiEXT
.type glBlendEquationSeparateiEXT, @function
glBlendEquationSeparateiEXT:
	jmp *slot_glBlendEquationSeparateiEXT(%rip)
lazy_glBlendEquationSeparateiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendEquationSeparateiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendEquationSeparateiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendEquationSeparateiEXT, .-glBlendEquationSeparateiEXT
.p2align 4
.globl glBlendEquationSeparateiOES
.type glBlendEquationSeparateiOES, @function
glBlendEquationSeparateiOES:
	jmp *slot_glBlendEquationSeparateiOES(%rip)
lazy_glBlendEquationSeparateiOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendEquationSeparateiOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendEquationSeparateiOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendEquationSeparateiOES, .-glBlendEquationSeparateiOES
.p2align 4
.globl glBlendEquationi
.type glBlendEquationi, @function
glBlendEquationi:
	jmp *slot_glBlendEquationi(%rip)
lazy_glBlendEquationi:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendEquationi(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendEquationi(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendEquationi, .-glBlendEquationi
.p2align 4
.globl glBlendEquationiEXT
.type glBlendEquationiEXT, @function
glBlendEquationiEXT:
	jmp *slot_glBlendEquationiEXT(%rip)
lazy_glBlendEquationiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendEquationiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendEquationiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendEquationiEXT, .-glBlendEquationiEXT
.p2align 4
.globl glBlendEquationiOES
.type glBlendEquationiOES, @function
glBlendEquationiOES:
	jmp *slot_glBlendEquationiOES(%rip)
lazy_glBlendEquationiOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendEquationiOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendEquationiOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendEquationiOES, .-glBlendEquationiOES
.p2align 4
.globl glBlendFuncSeparatei
.type glBlendFuncSeparatei, @function
glBlendFuncSeparatei:
	jmp *slot_glBlendFuncSeparatei(%rip)
lazy_glBlendFuncSeparatei:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendFuncSeparatei(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendFuncSeparatei(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendFuncSeparatei, .-glBlendFuncSeparatei
.p2align 4
.globl glBlendFuncSeparateiEXT
.type glBlendFuncSeparateiEXT, @function
glBlendFuncSeparateiEXT:
	jmp *slot_glBlendFuncSeparateiEXT(%rip)
lazy_glBlendFuncSeparateiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendFuncSeparateiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendFuncSeparateiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendFuncSeparateiEXT, .-glBlendFuncSeparateiEXT
.p2align 4
.globl glBlendFuncSeparateiOES
.type glBlendFuncSeparateiOES, @function
glBlendFuncSeparateiOES:
	jmp *slot_glBlendFuncSeparateiOES(%rip)
lazy_glBlendFuncSeparateiOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendFuncSeparateiOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendFuncSeparateiOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendFuncSeparateiOES, .-glBlendFuncSeparateiOES
.p2align 4
.globl glBlendFunci
.type glBlendFunci, @function
glBlendFunci:
	jmp *slot_glBlendFunci(%rip)
lazy_glBlendFunci:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendFunci(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendFunci(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendFunci, .-glBlendFunci
.p2align 4
.globl glBlendFunciEXT
.type glBlendFunciEXT, @function
glBlendFunciEXT:
	jmp *slot_glBlendFunciEXT(%rip)
lazy_glBlendFunciEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendFunciEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendFunciEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendFunciEXT, .-glBlendFunciEXT
.p2align 4
.globl glBlendFunciOES
.type glBlendFunciOES, @function
glBlendFunciOES:
	jmp *slot_glBlendFunciOES(%rip)
lazy_glBlendFunciOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendFunciOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendFunciOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendFunciOES, .-glBlendFunciOES
.p2align 4
.globl glBlendParameteriNV
.type glBlendParameteriNV, @function
glBlendParameteriNV:
	jmp *slot_glBlendParameteriNV(%rip)
lazy_glBlendParameteriNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlendParameteriNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlendParameteriNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlendParameteriNV, .-glBlendParameteriNV
.p2align 4
.globl glBlitFramebufferANGLE
.type glBlitFramebufferANGLE, @function
glBlitFramebufferANGLE:
	jmp *slot_glBlitFramebufferANGLE(%rip)
lazy_glBlitFramebufferANGLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlitFramebufferANGLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlitFramebufferANGLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlitFramebufferANGLE, .-glBlitFramebufferANGLE
.p2align 4
.globl glBlitFramebufferNV
.type glBlitFramebufferNV, @function
glBlitFramebufferNV:
	jmp *slot_glBlitFramebufferNV(%rip)
lazy_glBlitFramebufferNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBlitFramebufferNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBlitFramebufferNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBlitFramebufferNV, .-glBlitFramebufferNV
.p2align 4
.globl glBufferStorageEXT
.type glBufferStorageEXT, @function
glBufferStorageEXT:
	jmp *slot_glBufferStorageEXT(%rip)
lazy_glBufferStorageEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBufferStorageEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBufferStorageEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBufferStorageEXT, .-glBufferStorageEXT
.p2align 4
.globl glBufferStorageExternalEXT
.type glBufferStorageExternalEXT, @function
glBufferStorageExternalEXT:
	jmp *slot_glBufferStorageExternalEXT(%rip)
lazy_glBufferStorageExternalEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBufferStorageExternalEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBufferStorageExternalEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBufferStorageExternalEXT, .-glBufferStorageExternalEXT
.p2align 4
.globl glBufferStorageMemEXT
.type glBufferStorageMemEXT, @function
glBufferStorageMemEXT:
	jmp *slot_glBufferStorageMemEXT(%rip)
lazy_glBufferStorageMemEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glBufferStorageMemEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glBufferStorageMemEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glBufferStorageMemEXT, .-glBufferStorageMemEXT
.p2align 4
.globl glClearPixelLocalStorageuiEXT
.type glClearPixelLocalStorageuiEXT, @function
glClearPixelLocalStorageuiEXT:
	jmp *slot_glClearPixelLocalStorageuiEXT(%rip)
lazy_glClearPixelLocalStorageuiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glClearPixelLocalStorageuiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glClearPixelLocalStorageuiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glClearPixelLocalStorageuiEXT, .-glClearPixelLocalStorageuiEXT
.p2align 4
.globl glClearTexImageEXT
.type glClearTexImageEXT, @function
glClearTexImageEXT:
	jmp *slot_glClearTexImageEXT(%rip)
lazy_glClearTexImageEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glClearTexImageEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glClearTexImageEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glClearTexImageEXT, .-glClearTexImageEXT
.p2align 4
.globl glClearTexSubImageEXT
.type glClearTexSubImageEXT, @function
glClearTexSubImageEXT:
	jmp *slot_glClearTexSubImageEXT(%rip)
lazy_glClearTexSubImageEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glClearTexSubImageEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glClearTexSubImageEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glClearTexSubImageEXT, .-glClearTexSubImageEXT
.p2align 4
.globl glClientWaitSyncAPPLE
.type glClientWaitSyncAPPLE, @function
glClientWaitSyncAPPLE:
	jmp *slot_glClientWaitSyncAPPLE(%rip)
lazy_glClientWaitSyncAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glClientWaitSyncAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glClientWaitSyncAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glClientWaitSyncAPPLE, .-glClientWaitSyncAPPLE
.p2align 4
.globl glClipControlEXT
.type glClipControlEXT, @function
glClipControlEXT:
	jmp *slot_glClipControlEXT(%rip)
lazy_glClipControlEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glClipControlEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glClipControlEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glClipControlEXT, .-glClipControlEXT
.p2align 4
.globl glColorMaski
.type glColorMaski, @function
glColorMaski:
	jmp *slot_glColorMaski(%rip)
lazy_glColorMaski:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glColorMaski(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glColorMaski(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glColorMaski, .-glColorMaski
.p2align 4
.globl glColorMaskiEXT
.type glColorMaskiEXT, @function
glColorMaskiEXT:
	jmp *slot_glColorMaskiEXT(%rip)
lazy_glColorMaskiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glColorMaskiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glColorMaskiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glColorMaskiEXT, .-glColorMaskiEXT
.p2align 4
.globl glColorMaskiOES
.type glColorMaskiOES, @function
glColorMaskiOES:
	jmp *slot_glColorMaskiOES(%rip)
lazy_glColorMaskiOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glColorMaskiOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glColorMaskiOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glColorMaskiOES, .-glColorMaskiOES
.p2align 4
.globl glCompressedTexImage3DOES
.type glCompressedTexImage3DOES, @function
glCompressedTexImage3DOES:
	jmp *slot_glCompressedTexImage3DOES(%rip)
lazy_glCompressedTexImage3DOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCompressedTexImage3DOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCompressedTexImage3DOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCompressedTexImage3DOES, .-glCompressedTexImage3DOES
.p2align 4
.globl glCompressedTexSubImage3DOES
.type glCompressedTexSubImage3DOES, @function
glCompressedTexSubImage3DOES:
	jmp *slot_glCompressedTexSubImage3DOES(%rip)
lazy_glCompressedTexSubImage3DOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCompressedTexSubImage3DOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCompressedTexSubImage3DOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCompressedTexSubImage3DOES, .-glCompressedTexSubImage3DOES
.p2align 4
.globl glConservativeRasterParameteriNV
.type glConservativeRasterParameteriNV, @function
glConservativeRasterParameteriNV:
	jmp *slot_glConservativeRasterParameteriNV(%rip)
lazy_glConservativeRasterParameteriNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glConservativeRasterParameteriNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glConservativeRasterParameteriNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glConservativeRasterParameteriNV, .-glConservativeRasterParameteriNV
.p2align 4
.globl glCopyBufferSubDataNV
.type glCopyBufferSubDataNV, @function
glCopyBufferSubDataNV:
	jmp *slot_glCopyBufferSubDataNV(%rip)
lazy_glCopyBufferSubDataNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyBufferSubDataNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyBufferSubDataNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyBufferSubDataNV, .-glCopyBufferSubDataNV
.p2align 4
.globl glCopyImageSubData
.type glCopyImageSubData, @function
glCopyImageSubData:
	jmp *slot_glCopyImageSubData(%rip)
lazy_glCopyImageSubData:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyImageSubData(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyImageSubData(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyImageSubData, .-glCopyImageSubData
.p2align 4
.globl glCopyImageSubDataEXT
.type glCopyImageSubDataEXT, @function
glCopyImageSubDataEXT:
	jmp *slot_glCopyImageSubDataEXT(%rip)
lazy_glCopyImageSubDataEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyImageSubDataEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyImageSubDataEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyImageSubDataEXT, .-glCopyImageSubDataEXT
.p2align 4
.globl glCopyImageSubDataOES
.type glCopyImageSubDataOES, @function
glCopyImageSubDataOES:
	jmp *slot_glCopyImageSubDataOES(%rip)
lazy_glCopyImageSubDataOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyImageSubDataOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyImageSubDataOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyImageSubDataOES, .-glCopyImageSubDataOES
.p2align 4
.globl glCopyPathNV
.type glCopyPathNV, @function
glCopyPathNV:
	jmp *slot_glCopyPathNV(%rip)
lazy_glCopyPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyPathNV, .-glCopyPathNV
.p2align 4
.globl glCopyTexSubImage3DOES
.type glCopyTexSubImage3DOES, @function
glCopyTexSubImage3DOES:
	jmp *slot_glCopyTexSubImage3DOES(%rip)
lazy_glCopyTexSubImage3DOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyTexSubImage3DOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyTexSubImage3DOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyTexSubImage3DOES, .-glCopyTexSubImage3DOES
.p2align 4
.globl glCopyTextureLevelsAPPLE
.type glCopyTextureLevelsAPPLE, @function
glCopyTextureLevelsAPPLE:
	jmp *slot_glCopyTextureLevelsAPPLE(%rip)
lazy_glCopyTextureLevelsAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCopyTextureLevelsAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCopyTextureLevelsAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCopyTextureLevelsAPPLE, .-glCopyTextureLevelsAPPLE
.p2align 4
.globl glCoverFillPathInstancedNV
.type glCoverFillPathInstancedNV, @function
glCoverFillPathInstancedNV:
	jmp *slot_glCoverFillPathInstancedNV(%rip)
lazy_glCoverFillPathInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverFillPathInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverFillPathInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverFillPathInstancedNV, .-glCoverFillPathInstancedNV
.p2align 4
.globl glCoverFillPathNV
.type glCoverFillPathNV, @function
glCoverFillPathNV:
	jmp *slot_glCoverFillPathNV(%rip)
lazy_glCoverFillPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverFillPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverFillPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverFillPathNV, .-glCoverFillPathNV
.p2align 4
.globl glCoverStrokePathInstancedNV
.type glCoverStrokePathInstancedNV, @function
glCoverStrokePathInstancedNV:
	jmp *slot_glCoverStrokePathInstancedNV(%rip)
lazy_glCoverStrokePathInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverStrokePathInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverStrokePathInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverStrokePathInstancedNV, .-glCoverStrokePathInstancedNV
.p2align 4
.globl glCoverStrokePathNV
.type glCoverStrokePathNV, @function
glCoverStrokePathNV:
	jmp *slot_glCoverStrokePathNV(%rip)
lazy_glCoverStrokePathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverStrokePathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverStrokePathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverStrokePathNV, .-glCoverStrokePathNV
.p2align 4
.globl glCoverageMaskNV
.type glCoverageMaskNV, @function
glCoverageMaskNV:
	jmp *slot_glCoverageMaskNV(%rip)
lazy_glCoverageMaskNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverageMaskNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverageMaskNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverageMaskNV, .-glCoverageMaskNV
.p2align 4
.globl glCoverageModulationNV
.type glCoverageModulationNV, @function
glCoverageModulationNV:
	jmp *slot_glCoverageModulationNV(%rip)
lazy_glCoverageModulationNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverageModulationNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverageModulationNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverageModulationNV, .-glCoverageModulationNV
.p2align 4
.globl glCoverageModulationTableNV
.type glCoverageModulationTableNV, @function
glCoverageModulationTableNV:
	jmp *slot_glCoverageModulationTableNV(%rip)
lazy_glCoverageModulationTableNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverageModulationTableNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverageModulationTableNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverageModulationTableNV, .-glCoverageModulationTableNV
.p2align 4
.globl glCoverageOperationNV
.type glCoverageOperationNV, @function
glCoverageOperationNV:
	jmp *slot_glCoverageOperationNV(%rip)
lazy_glCoverageOperationNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCoverageOperationNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCoverageOperationNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCoverageOperationNV, .-glCoverageOperationNV
.p2align 4
.globl glCreateMemoryObjectsEXT
.type glCreateMemoryObjectsEXT, @function
glCreateMemoryObjectsEXT:
	jmp *slot_glCreateMemoryObjectsEXT(%rip)
lazy_glCreateMemoryObjectsEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCreateMemoryObjectsEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCreateMemoryObjectsEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCreateMemoryObjectsEXT, .-glCreateMemoryObjectsEXT
.p2align 4
.globl glCreatePerfQueryINTEL
.type glCreatePerfQueryINTEL, @function
glCreatePerfQueryINTEL:
	jmp *slot_glCreatePerfQueryINTEL(%rip)
lazy_glCreatePerfQueryINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCreatePerfQueryINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCreatePerfQueryINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCreatePerfQueryINTEL, .-glCreatePerfQueryINTEL
.p2align 4
.globl glCreateShaderProgramv
.type glCreateShaderProgramv, @function
glCreateShaderProgramv:
	jmp *slot_glCreateShaderProgramv(%rip)
lazy_glCreateShaderProgramv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCreateShaderProgramv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCreateShaderProgramv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCreateShaderProgramv, .-glCreateShaderProgramv
.p2align 4
.globl glCreateShaderProgramvEXT
.type glCreateShaderProgramvEXT, @function
glCreateShaderProgramvEXT:
	jmp *slot_glCreateShaderProgramvEXT(%rip)
lazy_glCreateShaderProgramvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glCreateShaderProgramvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glCreateShaderProgramvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glCreateShaderProgramvEXT, .-glCreateShaderProgramvEXT
.p2align 4
.globl glDebugMessageCallback
.type glDebugMessageCallback, @function
glDebugMessageCallback:
	jmp *slot_glDebugMessageCallback(%rip)
lazy_glDebugMessageCallback:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDebugMessageCallback(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDebugMessageCallback(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDebugMessageCallback, .-glDebugMessageCallback
.p2align 4
.globl glDebugMessageCallbackKHR
.type glDebugMessageCallbackKHR, @function
glDebugMessageCallbackKHR:
	jmp *slot_glDebugMessageCallbackKHR(%rip)
lazy_glDebugMessageCallbackKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDebugMessageCallbackKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDebugMessageCallbackKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDebugMessageCallbackKHR, .-glDebugMessageCallbackKHR
.p2align 4
.globl glDebugMessageControl
.type glDebugMessageControl, @function
glDebugMessageControl:
	jmp *slot_glDebugMessageControl(%rip)
lazy_glDebugMessageControl:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDebugMessageControl(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDebugMessageControl(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDebugMessageControl, .-glDebugMessageControl
.p2align 4
.globl glDebugMessageControlKHR
.type glDebugMessageControlKHR, @function
glDebugMessageControlKHR:
	jmp *slot_glDebugMessageControlKHR(%rip)
lazy_glDebugMessageControlKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDebugMessageControlKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDebugMessageControlKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDebugMessageControlKHR, .-glDebugMessageControlKHR
.p2align 4
.globl glDebugMessageInsert
.type glDebugMessageInsert, @function
glDebugMessageInsert:
	jmp *slot_glDebugMessageInsert(%rip)
lazy_glDebugMessageInsert:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDebugMessageInsert(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDebugMessageInsert(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDebugMessageInsert, .-glDebugMessageInsert
.p2align 4
.globl glDebugMessageInsertKHR
.type glDebugMessageInsertKHR, @function
glDebugMessageInsertKHR:
	jmp *slot_glDebugMessageInsertKHR(%rip)
lazy_glDebugMessageInsertKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDebugMessageInsertKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDebugMessageInsertKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDebugMessageInsertKHR, .-glDebugMessageInsertKHR
.p2align 4
.globl glDeleteFencesNV
.type glDeleteFencesNV, @function
glDeleteFencesNV:
	jmp *slot_glDeleteFencesNV(%rip)
lazy_glDeleteFencesNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteFencesNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteFencesNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteFencesNV, .-glDeleteFencesNV
.p2align 4
.globl glDeleteMemoryObjectsEXT
.type glDeleteMemoryObjectsEXT, @function
glDeleteMemoryObjectsEXT:
	jmp *slot_glDeleteMemoryObjectsEXT(%rip)
lazy_glDeleteMemoryObjectsEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteMemoryObjectsEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteMemoryObjectsEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteMemoryObjectsEXT, .-glDeleteMemoryObjectsEXT
.p2align 4
.globl glDeletePathsNV
.type glDeletePathsNV, @function
glDeletePathsNV:
	jmp *slot_glDeletePathsNV(%rip)
lazy_glDeletePathsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeletePathsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeletePathsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeletePathsNV, .-glDeletePathsNV
.p2align 4
.globl glDeletePerfMonitorsAMD
.type glDeletePerfMonitorsAMD, @function
glDeletePerfMonitorsAMD:
	jmp *slot_glDeletePerfMonitorsAMD(%rip)
lazy_glDeletePerfMonitorsAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeletePerfMonitorsAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeletePerfMonitorsAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeletePerfMonitorsAMD, .-glDeletePerfMonitorsAMD
.p2align 4
.globl glDeletePerfQueryINTEL
.type glDeletePerfQueryINTEL, @function
glDeletePerfQueryINTEL:
	jmp *slot_glDeletePerfQueryINTEL(%rip)
lazy_glDeletePerfQueryINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeletePerfQueryINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeletePerfQueryINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeletePerfQueryINTEL, .-glDeletePerfQueryINTEL
.p2align 4
.globl glDeleteProgramPipelines
.type glDeleteProgramPipelines, @function
glDeleteProgramPipelines:
	jmp *slot_glDeleteProgramPipelines(%rip)
lazy_glDeleteProgramPipelines:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteProgramPipelines(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteProgramPipelines(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteProgramPipelines, .-glDeleteProgramPipelines
.p2align 4
.globl glDeleteProgramPipelinesEXT
.type glDeleteProgramPipelinesEXT, @function
glDeleteProgramPipelinesEXT:
	jmp *slot_glDeleteProgramPipelinesEXT(%rip)
lazy_glDeleteProgramPipelinesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteProgramPipelinesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteProgramPipelinesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteProgramPipelinesEXT, .-glDeleteProgramPipelinesEXT
.p2align 4
.globl glDeleteQueriesEXT
.type glDeleteQueriesEXT, @function
glDeleteQueriesEXT:
	jmp *slot_glDeleteQueriesEXT(%rip)
lazy_glDeleteQueriesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteQueriesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteQueriesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteQueriesEXT, .-glDeleteQueriesEXT
.p2align 4
.globl glDeleteSemaphoresEXT
.type glDeleteSemaphoresEXT, @function
glDeleteSemaphoresEXT:
	jmp *slot_glDeleteSemaphoresEXT(%rip)
lazy_glDeleteSemaphoresEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteSemaphoresEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteSemaphoresEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteSemaphoresEXT, .-glDeleteSemaphoresEXT
.p2align 4
.globl glDeleteSyncAPPLE
.type glDeleteSyncAPPLE, @function
glDeleteSyncAPPLE:
	jmp *slot_glDeleteSyncAPPLE(%rip)
lazy_glDeleteSyncAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteSyncAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteSyncAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteSyncAPPLE, .-glDeleteSyncAPPLE
.p2align 4
.globl glDeleteVertexArraysOES
.type glDeleteVertexArraysOES, @function
glDeleteVertexArraysOES:
	jmp *slot_glDeleteVertexArraysOES(%rip)
lazy_glDeleteVertexArraysOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDeleteVertexArraysOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDeleteVertexArraysOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDeleteVertexArraysOES, .-glDeleteVertexArraysOES
.p2align 4
.globl glDepthRangeArrayfvNV
.type glDepthRangeArrayfvNV, @function
glDepthRangeArrayfvNV:
	jmp *slot_glDepthRangeArrayfvNV(%rip)
lazy_glDepthRangeArrayfvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDepthRangeArrayfvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDepthRangeArrayfvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDepthRangeArrayfvNV, .-glDepthRangeArrayfvNV
.p2align 4
.globl glDepthRangeArrayfvOES
.type glDepthRangeArrayfvOES, @function
glDepthRangeArrayfvOES:
	jmp *slot_glDepthRangeArrayfvOES(%rip)
lazy_glDepthRangeArrayfvOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDepthRangeArrayfvOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDepthRangeArrayfvOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDepthRangeArrayfvOES, .-glDepthRangeArrayfvOES
.p2align 4
.globl glDepthRangeIndexedfNV
.type glDepthRangeIndexedfNV, @function
glDepthRangeIndexedfNV:
	jmp *slot_glDepthRangeIndexedfNV(%rip)
lazy_glDepthRangeIndexedfNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDepthRangeIndexedfNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDepthRangeIndexedfNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDepthRangeIndexedfNV, .-glDepthRangeIndexedfNV
.p2align 4
.globl glDepthRangeIndexedfOES
.type glDepthRangeIndexedfOES, @function
glDepthRangeIndexedfOES:
	jmp *slot_glDepthRangeIndexedfOES(%rip)
lazy_glDepthRangeIndexedfOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDepthRangeIndexedfOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDepthRangeIndexedfOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDepthRangeIndexedfOES, .-glDepthRangeIndexedfOES
.p2align 4
.globl glDisableDriverControlQCOM
.type glDisableDriverControlQCOM, @function
glDisableDriverControlQCOM:
	jmp *slot_glDisableDriverControlQCOM(%rip)
lazy_glDisableDriverControlQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDisableDriverControlQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDisableDriverControlQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDisableDriverControlQCOM, .-glDisableDriverControlQCOM
.p2align 4
.globl glDisablei
.type glDisablei, @function
glDisablei:
	jmp *slot_glDisablei(%rip)
lazy_glDisablei:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDisablei(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDisablei(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDisablei, .-glDisablei
.p2align 4
.globl glDisableiEXT
.type glDisableiEXT, @function
glDisableiEXT:
	jmp *slot_glDisableiEXT(%rip)
lazy_glDisableiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDisableiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDisableiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDisableiEXT, .-glDisableiEXT
.p2align 4
.globl glDisableiNV
.type glDisableiNV, @function
glDisableiNV:
	jmp *slot_glDisableiNV(%rip)
lazy_glDisableiNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDisableiNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDisableiNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDisableiNV, .-glDisableiNV
.p2align 4
.globl glDisableiOES
.type glDisableiOES, @function
glDisableiOES:
	jmp *slot_glDisableiOES(%rip)
lazy_glDisableiOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDisableiOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDisableiOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDisableiOES, .-glDisableiOES
.p2align 4
.globl glDiscardFramebufferEXT
.type glDiscardFramebufferEXT, @function
glDiscardFramebufferEXT:
	jmp *slot_glDiscardFramebufferEXT(%rip)
lazy_glDiscardFramebufferEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDiscardFramebufferEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDiscardFramebufferEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDiscardFramebufferEXT, .-glDiscardFramebufferEXT
.p2align 4
.globl glDispatchCompute
.type glDispatchCompute, @function
glDispatchCompute:
	jmp *slot_glDispatchCompute(%rip)
lazy_glDispatchCompute:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDispatchCompute(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDispatchCompute(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDispatchCompute, .-glDispatchCompute
.p2align 4
.globl glDispatchComputeIndirect
.type glDispatchComputeIndirect, @function
glDispatchComputeIndirect:
	jmp *slot_glDispatchComputeIndirect(%rip)
lazy_glDispatchComputeIndirect:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDispatchComputeIndirect(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDispatchComputeIndirect(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDispatchComputeIndirect, .-glDispatchComputeIndirect
.p2align 4
.globl glDrawArraysIndirect
.type glDrawArraysIndirect, @function
glDrawArraysIndirect:
	jmp *slot_glDrawArraysIndirect(%rip)
lazy_glDrawArraysIndirect:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawArraysIndirect(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawArraysIndirect(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawArraysIndirect, .-glDrawArraysIndirect
.p2align 4
.globl glDrawArraysInstancedANGLE
.type glDrawArraysInstancedANGLE, @function
glDrawArraysInstancedANGLE:
	jmp *slot_glDrawArraysInstancedANGLE(%rip)
lazy_glDrawArraysInstancedANGLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawArraysInstancedANGLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawArraysInstancedANGLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawArraysInstancedANGLE, .-glDrawArraysInstancedANGLE
.p2align 4
.globl glDrawArraysInstancedBaseInstanceEXT
.type glDrawArraysInstancedBaseInstanceEXT, @function
glDrawArraysInstancedBaseInstanceEXT:
	jmp *slot_glDrawArraysInstancedBaseInstanceEXT(%rip)
lazy_glDrawArraysInstancedBaseInstanceEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawArraysInstancedBaseInstanceEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawArraysInstancedBaseInstanceEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawArraysInstancedBaseInstanceEXT, .-glDrawArraysInstancedBaseInstanceEXT
.p2align 4
.globl glDrawArraysInstancedEXT
.type glDrawArraysInstancedEXT, @function
glDrawArraysInstancedEXT:
	jmp *slot_glDrawArraysInstancedEXT(%rip)
lazy_glDrawArraysInstancedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawArraysInstancedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawArraysInstancedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawArraysInstancedEXT, .-glDrawArraysInstancedEXT
.p2align 4
.globl glDrawArraysInstancedNV
.type glDrawArraysInstancedNV, @function
glDrawArraysInstancedNV:
	jmp *slot_glDrawArraysInstancedNV(%rip)
lazy_glDrawArraysInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawArraysInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawArraysInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawArraysInstancedNV, .-glDrawArraysInstancedNV
.p2align 4
.globl glDrawBuffersEXT
.type glDrawBuffersEXT, @function
glDrawBuffersEXT:
	jmp *slot_glDrawBuffersEXT(%rip)
lazy_glDrawBuffersEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawBuffersEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawBuffersEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawBuffersEXT, .-glDrawBuffersEXT
.p2align 4
.globl glDrawBuffersIndexedEXT
.type glDrawBuffersIndexedEXT, @function
glDrawBuffersIndexedEXT:
	jmp *slot_glDrawBuffersIndexedEXT(%rip)
lazy_glDrawBuffersIndexedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawBuffersIndexedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawBuffersIndexedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawBuffersIndexedEXT, .-glDrawBuffersIndexedEXT
.p2align 4
.globl glDrawBuffersNV
.type glDrawBuffersNV, @function
glDrawBuffersNV:
	jmp *slot_glDrawBuffersNV(%rip)
lazy_glDrawBuffersNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawBuffersNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawBuffersNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawBuffersNV, .-glDrawBuffersNV
.p2align 4
.globl glDrawElementsBaseVertex
.type glDrawElementsBaseVertex, @function
glDrawElementsBaseVertex:
	jmp *slot_glDrawElementsBaseVertex(%rip)
lazy_glDrawElementsBaseVertex:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsBaseVertex(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsBaseVertex(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsBaseVertex, .-glDrawElementsBaseVertex
.p2align 4
.globl glDrawElementsBaseVertexEXT
.type glDrawElementsBaseVertexEXT, @function
glDrawElementsBaseVertexEXT:
	jmp *slot_glDrawElementsBaseVertexEXT(%rip)
lazy_glDrawElementsBaseVertexEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsBaseVertexEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsBaseVertexEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsBaseVertexEXT, .-glDrawElementsBaseVertexEXT
.p2align 4
.globl glDrawElementsBaseVertexOES
.type glDrawElementsBaseVertexOES, @function
glDrawElementsBaseVertexOES:
	jmp *slot_glDrawElementsBaseVertexOES(%rip)
lazy_glDrawElementsBaseVertexOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsBaseVertexOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsBaseVertexOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsBaseVertexOES, .-glDrawElementsBaseVertexOES
.p2align 4
.globl glDrawElementsIndirect
.type glDrawElementsIndirect, @function
glDrawElementsIndirect:
	jmp *slot_glDrawElementsIndirect(%rip)
lazy_glDrawElementsIndirect:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsIndirect(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsIndirect(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsIndirect, .-glDrawElementsIndirect
.p2align 4
.globl glDrawElementsInstancedANGLE
.type glDrawElementsInstancedANGLE, @function
glDrawElementsInstancedANGLE:
	jmp *slot_glDrawElementsInstancedANGLE(%rip)
lazy_glDrawElementsInstancedANGLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedANGLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedANGLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedANGLE, .-glDrawElementsInstancedANGLE
.p2align 4
.globl glDrawElementsInstancedBaseInstanceEXT
.type glDrawElementsInstancedBaseInstanceEXT, @function
glDrawElementsInstancedBaseInstanceEXT:
	jmp *slot_glDrawElementsInstancedBaseInstanceEXT(%rip)
lazy_glDrawElementsInstancedBaseInstanceEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedBaseInstanceEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedBaseInstanceEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedBaseInstanceEXT, .-glDrawElementsInstancedBaseInstanceEXT
.p2align 4
.globl glDrawElementsInstancedBaseVertex
.type glDrawElementsInstancedBaseVertex, @function
glDrawElementsInstancedBaseVertex:
	jmp *slot_glDrawElementsInstancedBaseVertex(%rip)
lazy_glDrawElementsInstancedBaseVertex:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedBaseVertex(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedBaseVertex(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedBaseVertex, .-glDrawElementsInstancedBaseVertex
.p2align 4
.globl glDrawElementsInstancedBaseVertexBaseInstanceEXT
.type glDrawElementsInstancedBaseVertexBaseInstanceEXT, @function
glDrawElementsInstancedBaseVertexBaseInstanceEXT:
	jmp *slot_glDrawElementsInstancedBaseVertexBaseInstanceEXT(%rip)
lazy_glDrawElementsInstancedBaseVertexBaseInstanceEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedBaseVertexBaseInstanceEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedBaseVertexBaseInstanceEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedBaseVertexBaseInstanceEXT, .-glDrawElementsInstancedBaseVertexBaseInstanceEXT
.p2align 4
.globl glDrawElementsInstancedBaseVertexEXT
.type glDrawElementsInstancedBaseVertexEXT, @function
glDrawElementsInstancedBaseVertexEXT:
	jmp *slot_glDrawElementsInstancedBaseVertexEXT(%rip)
lazy_glDrawElementsInstancedBaseVertexEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedBaseVertexEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedBaseVertexEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedBaseVertexEXT, .-glDrawElementsInstancedBaseVertexEXT
.p2align 4
.globl glDrawElementsInstancedBaseVertexOES
.type glDrawElementsInstancedBaseVertexOES, @function
glDrawElementsInstancedBaseVertexOES:
	jmp *slot_glDrawElementsInstancedBaseVertexOES(%rip)
lazy_glDrawElementsInstancedBaseVertexOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedBaseVertexOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedBaseVertexOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedBaseVertexOES, .-glDrawElementsInstancedBaseVertexOES
.p2align 4
.globl glDrawElementsInstancedEXT
.type glDrawElementsInstancedEXT, @function
glDrawElementsInstancedEXT:
	jmp *slot_glDrawElementsInstancedEXT(%rip)
lazy_glDrawElementsInstancedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedEXT, .-glDrawElementsInstancedEXT
.p2align 4
.globl glDrawElementsInstancedNV
.type glDrawElementsInstancedNV, @function
glDrawElementsInstancedNV:
	jmp *slot_glDrawElementsInstancedNV(%rip)
lazy_glDrawElementsInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawElementsInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawElementsInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawElementsInstancedNV, .-glDrawElementsInstancedNV
.p2align 4
.globl glDrawRangeElementsBaseVertex
.type glDrawRangeElementsBaseVertex, @function
glDrawRangeElementsBaseVertex:
	jmp *slot_glDrawRangeElementsBaseVertex(%rip)
lazy_glDrawRangeElementsBaseVertex:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawRangeElementsBaseVertex(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawRangeElementsBaseVertex(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawRangeElementsBaseVertex, .-glDrawRangeElementsBaseVertex
.p2align 4
.globl glDrawRangeElementsBaseVertexEXT
.type glDrawRangeElementsBaseVertexEXT, @function
glDrawRangeElementsBaseVertexEXT:
	jmp *slot_glDrawRangeElementsBaseVertexEXT(%rip)
lazy_glDrawRangeElementsBaseVertexEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawRangeElementsBaseVertexEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawRangeElementsBaseVertexEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawRangeElementsBaseVertexEXT, .-glDrawRangeElementsBaseVertexEXT
.p2align 4
.globl glDrawRangeElementsBaseVertexOES
.type glDrawRangeElementsBaseVertexOES, @function
glDrawRangeElementsBaseVertexOES:
	jmp *slot_glDrawRangeElementsBaseVertexOES(%rip)
lazy_glDrawRangeElementsBaseVertexOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawRangeElementsBaseVertexOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawRangeElementsBaseVertexOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawRangeElementsBaseVertexOES, .-glDrawRangeElementsBaseVertexOES
.p2align 4
.globl glDrawTransformFeedbackEXT
.type glDrawTransformFeedbackEXT, @function
glDrawTransformFeedbackEXT:
	jmp *slot_glDrawTransformFeedbackEXT(%rip)
lazy_glDrawTransformFeedbackEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawTransformFeedbackEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawTransformFeedbackEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawTransformFeedbackEXT, .-glDrawTransformFeedbackEXT
.p2align 4
.globl glDrawTransformFeedbackInstancedEXT
.type glDrawTransformFeedbackInstancedEXT, @function
glDrawTransformFeedbackInstancedEXT:
	jmp *slot_glDrawTransformFeedbackInstancedEXT(%rip)
lazy_glDrawTransformFeedbackInstancedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawTransformFeedbackInstancedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawTransformFeedbackInstancedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawTransformFeedbackInstancedEXT, .-glDrawTransformFeedbackInstancedEXT
.p2align 4
.globl glDrawVkImageNV
.type glDrawVkImageNV, @function
glDrawVkImageNV:
	jmp *slot_glDrawVkImageNV(%rip)
lazy_glDrawVkImageNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glDrawVkImageNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glDrawVkImageNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glDrawVkImageNV, .-glDrawVkImageNV
.p2align 4
.globl glEGLImageTargetRenderbufferStorageOES
.type glEGLImageTargetRenderbufferStorageOES, @function
glEGLImageTargetRenderbufferStorageOES:
	jmp *slot_glEGLImageTargetRenderbufferStorageOES(%rip)
lazy_glEGLImageTargetRenderbufferStorageOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEGLImageTargetRenderbufferStorageOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEGLImageTargetRenderbufferStorageOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEGLImageTargetRenderbufferStorageOES, .-glEGLImageTargetRenderbufferStorageOES
.p2align 4
.globl glEGLImageTargetTexStorageEXT
.type glEGLImageTargetTexStorageEXT, @function
glEGLImageTargetTexStorageEXT:
	jmp *slot_glEGLImageTargetTexStorageEXT(%rip)
lazy_glEGLImageTargetTexStorageEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEGLImageTargetTexStorageEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEGLImageTargetTexStorageEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEGLImageTargetTexStorageEXT, .-glEGLImageTargetTexStorageEXT
.p2align 4
.globl glEGLImageTargetTextureStorageEXT
.type glEGLImageTargetTextureStorageEXT, @function
glEGLImageTargetTextureStorageEXT:
	jmp *slot_glEGLImageTargetTextureStorageEXT(%rip)
lazy_glEGLImageTargetTextureStorageEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEGLImageTargetTextureStorageEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEGLImageTargetTextureStorageEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEGLImageTargetTextureStorageEXT, .-glEGLImageTargetTextureStorageEXT
.p2align 4
.globl glEnableDriverControlQCOM
.type glEnableDriverControlQCOM, @function
glEnableDriverControlQCOM:
	jmp *slot_glEnableDriverControlQCOM(%rip)
lazy_glEnableDriverControlQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEnableDriverControlQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEnableDriverControlQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEnableDriverControlQCOM, .-glEnableDriverControlQCOM
.p2align 4
.globl glEnablei
.type glEnablei, @function
glEnablei:
	jmp *slot_glEnablei(%rip)
lazy_glEnablei:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEnablei(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEnablei(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEnablei, .-glEnablei
.p2align 4
.globl glEnableiEXT
.type glEnableiEXT, @function
glEnableiEXT:
	jmp *slot_glEnableiEXT(%rip)
lazy_glEnableiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEnableiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEnableiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEnableiEXT, .-glEnableiEXT
.p2align 4
.globl glEnableiNV
.type glEnableiNV, @function
glEnableiNV:
	jmp *slot_glEnableiNV(%rip)
lazy_glEnableiNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEnableiNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEnableiNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEnableiNV, .-glEnableiNV
.p2align 4
.globl glEnableiOES
.type glEnableiOES, @function
glEnableiOES:
	jmp *slot_glEnableiOES(%rip)
lazy_glEnableiOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEnableiOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEnableiOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEnableiOES, .-glEnableiOES
.p2align 4
.globl glEndConditionalRenderNV
.type glEndConditionalRenderNV, @function
glEndConditionalRenderNV:
	jmp *slot_glEndConditionalRenderNV(%rip)
lazy_glEndConditionalRenderNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEndConditionalRenderNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEndConditionalRenderNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEndConditionalRenderNV, .-glEndConditionalRenderNV
.p2align 4
.globl glEndPerfMonitorAMD
.type glEndPerfMonitorAMD, @function
glEndPerfMonitorAMD:
	jmp *slot_glEndPerfMonitorAMD(%rip)
lazy_glEndPerfMonitorAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEndPerfMonitorAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEndPerfMonitorAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEndPerfMonitorAMD, .-glEndPerfMonitorAMD
.p2align 4
.globl glEndPerfQueryINTEL
.type glEndPerfQueryINTEL, @function
glEndPerfQueryINTEL:
	jmp *slot_glEndPerfQueryINTEL(%rip)
lazy_glEndPerfQueryINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEndPerfQueryINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEndPerfQueryINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEndPerfQueryINTEL, .-glEndPerfQueryINTEL
.p2align 4
.globl glEndQueryEXT
.type glEndQueryEXT, @function
glEndQueryEXT:
	jmp *slot_glEndQueryEXT(%rip)
lazy_glEndQueryEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEndQueryEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEndQueryEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEndQueryEXT, .-glEndQueryEXT
.p2align 4
.globl glEndTilingQCOM
.type glEndTilingQCOM, @function
glEndTilingQCOM:
	jmp *slot_glEndTilingQCOM(%rip)
lazy_glEndTilingQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glEndTilingQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glEndTilingQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glEndTilingQCOM, .-glEndTilingQCOM
.p2align 4
.globl glExtGetBufferPointervQCOM
.type glExtGetBufferPointervQCOM, @function
glExtGetBufferPointervQCOM:
	jmp *slot_glExtGetBufferPointervQCOM(%rip)
lazy_glExtGetBufferPointervQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetBufferPointervQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetBufferPointervQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetBufferPointervQCOM, .-glExtGetBufferPointervQCOM
.p2align 4
.globl glExtGetBuffersQCOM
.type glExtGetBuffersQCOM, @function
glExtGetBuffersQCOM:
	jmp *slot_glExtGetBuffersQCOM(%rip)
lazy_glExtGetBuffersQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetBuffersQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetBuffersQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetBuffersQCOM, .-glExtGetBuffersQCOM
.p2align 4
.globl glExtGetFramebuffersQCOM
.type glExtGetFramebuffersQCOM, @function
glExtGetFramebuffersQCOM:
	jmp *slot_glExtGetFramebuffersQCOM(%rip)
lazy_glExtGetFramebuffersQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetFramebuffersQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetFramebuffersQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetFramebuffersQCOM, .-glExtGetFramebuffersQCOM
.p2align 4
.globl glExtGetProgramBinarySourceQCOM
.type glExtGetProgramBinarySourceQCOM, @function
glExtGetProgramBinarySourceQCOM:
	jmp *slot_glExtGetProgramBinarySourceQCOM(%rip)
lazy_glExtGetProgramBinarySourceQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetProgramBinarySourceQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetProgramBinarySourceQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetProgramBinarySourceQCOM, .-glExtGetProgramBinarySourceQCOM
.p2align 4
.globl glExtGetProgramsQCOM
.type glExtGetProgramsQCOM, @function
glExtGetProgramsQCOM:
	jmp *slot_glExtGetProgramsQCOM(%rip)
lazy_glExtGetProgramsQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetProgramsQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetProgramsQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetProgramsQCOM, .-glExtGetProgramsQCOM
.p2align 4
.globl glExtGetRenderbuffersQCOM
.type glExtGetRenderbuffersQCOM, @function
glExtGetRenderbuffersQCOM:
	jmp *slot_glExtGetRenderbuffersQCOM(%rip)
lazy_glExtGetRenderbuffersQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetRenderbuffersQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetRenderbuffersQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetRenderbuffersQCOM, .-glExtGetRenderbuffersQCOM
.p2align 4
.globl glExtGetShadersQCOM
.type glExtGetShadersQCOM, @function
glExtGetShadersQCOM:
	jmp *slot_glExtGetShadersQCOM(%rip)
lazy_glExtGetShadersQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetShadersQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetShadersQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetShadersQCOM, .-glExtGetShadersQCOM
.p2align 4
.globl glExtGetTexLevelParameterivQCOM
.type glExtGetTexLevelParameterivQCOM, @function
glExtGetTexLevelParameterivQCOM:
	jmp *slot_glExtGetTexLevelParameterivQCOM(%rip)
lazy_glExtGetTexLevelParameterivQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetTexLevelParameterivQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetTexLevelParameterivQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetTexLevelParameterivQCOM, .-glExtGetTexLevelParameterivQCOM
.p2align 4
.globl glExtGetTexSubImageQCOM
.type glExtGetTexSubImageQCOM, @function
glExtGetTexSubImageQCOM:
	jmp *slot_glExtGetTexSubImageQCOM(%rip)
lazy_glExtGetTexSubImageQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetTexSubImageQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetTexSubImageQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetTexSubImageQCOM, .-glExtGetTexSubImageQCOM
.p2align 4
.globl glExtGetTexturesQCOM
.type glExtGetTexturesQCOM, @function
glExtGetTexturesQCOM:
	jmp *slot_glExtGetTexturesQCOM(%rip)
lazy_glExtGetTexturesQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtGetTexturesQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtGetTexturesQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtGetTexturesQCOM, .-glExtGetTexturesQCOM
.p2align 4
.globl glExtIsProgramBinaryQCOM
.type glExtIsProgramBinaryQCOM, @function
glExtIsProgramBinaryQCOM:
	jmp *slot_glExtIsProgramBinaryQCOM(%rip)
lazy_glExtIsProgramBinaryQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtIsProgramBinaryQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtIsProgramBinaryQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtIsProgramBinaryQCOM, .-glExtIsProgramBinaryQCOM
.p2align 4
.globl glExtTexObjectStateOverrideiQCOM
.type glExtTexObjectStateOverrideiQCOM, @function
glExtTexObjectStateOverrideiQCOM:
	jmp *slot_glExtTexObjectStateOverrideiQCOM(%rip)
lazy_glExtTexObjectStateOverrideiQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glExtTexObjectStateOverrideiQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glExtTexObjectStateOverrideiQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glExtTexObjectStateOverrideiQCOM, .-glExtTexObjectStateOverrideiQCOM
.p2align 4
.globl glFenceSyncAPPLE
.type glFenceSyncAPPLE, @function
glFenceSyncAPPLE:
	jmp *slot_glFenceSyncAPPLE(%rip)
lazy_glFenceSyncAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFenceSyncAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFenceSyncAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFenceSyncAPPLE, .-glFenceSyncAPPLE
.p2align 4
.globl glFinishFenceNV
.type glFinishFenceNV, @function
glFinishFenceNV:
	jmp *slot_glFinishFenceNV(%rip)
lazy_glFinishFenceNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFinishFenceNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFinishFenceNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFinishFenceNV, .-glFinishFenceNV
.p2align 4
.globl glFlushMappedBufferRangeEXT
.type glFlushMappedBufferRangeEXT, @function
glFlushMappedBufferRangeEXT:
	jmp *slot_glFlushMappedBufferRangeEXT(%rip)
lazy_glFlushMappedBufferRangeEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFlushMappedBufferRangeEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFlushMappedBufferRangeEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFlushMappedBufferRangeEXT, .-glFlushMappedBufferRangeEXT
.p2align 4
.globl glFragmentCoverageColorNV
.type glFragmentCoverageColorNV, @function
glFragmentCoverageColorNV:
	jmp *slot_glFragmentCoverageColorNV(%rip)
lazy_glFragmentCoverageColorNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFragmentCoverageColorNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFragmentCoverageColorNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFragmentCoverageColorNV, .-glFragmentCoverageColorNV
.p2align 4
.globl glFramebufferFetchBarrierEXT
.type glFramebufferFetchBarrierEXT, @function
glFramebufferFetchBarrierEXT:
	jmp *slot_glFramebufferFetchBarrierEXT(%rip)
lazy_glFramebufferFetchBarrierEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferFetchBarrierEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferFetchBarrierEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferFetchBarrierEXT, .-glFramebufferFetchBarrierEXT
.p2align 4
.globl glFramebufferFetchBarrierQCOM
.type glFramebufferFetchBarrierQCOM, @function
glFramebufferFetchBarrierQCOM:
	jmp *slot_glFramebufferFetchBarrierQCOM(%rip)
lazy_glFramebufferFetchBarrierQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferFetchBarrierQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferFetchBarrierQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferFetchBarrierQCOM, .-glFramebufferFetchBarrierQCOM
.p2align 4
.globl glFramebufferFoveationConfigQCOM
.type glFramebufferFoveationConfigQCOM, @function
glFramebufferFoveationConfigQCOM:
	jmp *slot_glFramebufferFoveationConfigQCOM(%rip)
lazy_glFramebufferFoveationConfigQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferFoveationConfigQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferFoveationConfigQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferFoveationConfigQCOM, .-glFramebufferFoveationConfigQCOM
.p2align 4
.globl glFramebufferFoveationParametersQCOM
.type glFramebufferFoveationParametersQCOM, @function
glFramebufferFoveationParametersQCOM:
	jmp *slot_glFramebufferFoveationParametersQCOM(%rip)
lazy_glFramebufferFoveationParametersQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferFoveationParametersQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferFoveationParametersQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferFoveationParametersQCOM, .-glFramebufferFoveationParametersQCOM
.p2align 4
.globl glFramebufferParameteri
.type glFramebufferParameteri, @function
glFramebufferParameteri:
	jmp *slot_glFramebufferParameteri(%rip)
lazy_glFramebufferParameteri:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferParameteri(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferParameteri(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferParameteri, .-glFramebufferParameteri
.p2align 4
.globl glFramebufferPixelLocalStorageSizeEXT
.type glFramebufferPixelLocalStorageSizeEXT, @function
glFramebufferPixelLocalStorageSizeEXT:
	jmp *slot_glFramebufferPixelLocalStorageSizeEXT(%rip)
lazy_glFramebufferPixelLocalStorageSizeEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferPixelLocalStorageSizeEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferPixelLocalStorageSizeEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferPixelLocalStorageSizeEXT, .-glFramebufferPixelLocalStorageSizeEXT
.p2align 4
.globl glFramebufferSampleLocationsfvNV
.type glFramebufferSampleLocationsfvNV, @function
glFramebufferSampleLocationsfvNV:
	jmp *slot_glFramebufferSampleLocationsfvNV(%rip)
lazy_glFramebufferSampleLocationsfvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferSampleLocationsfvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferSampleLocationsfvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferSampleLocationsfvNV, .-glFramebufferSampleLocationsfvNV
.p2align 4
.globl glFramebufferTexture
.type glFramebufferTexture, @function
glFramebufferTexture:
	jmp *slot_glFramebufferTexture(%rip)
lazy_glFramebufferTexture:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTexture(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTexture(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTexture, .-glFramebufferTexture
.p2align 4
.globl glFramebufferTexture2DDownsampleIMG
.type glFramebufferTexture2DDownsampleIMG, @function
glFramebufferTexture2DDownsampleIMG:
	jmp *slot_glFramebufferTexture2DDownsampleIMG(%rip)
lazy_glFramebufferTexture2DDownsampleIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTexture2DDownsampleIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTexture2DDownsampleIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTexture2DDownsampleIMG, .-glFramebufferTexture2DDownsampleIMG
.p2align 4
.globl glFramebufferTexture2DMultisampleEXT
.type glFramebufferTexture2DMultisampleEXT, @function
glFramebufferTexture2DMultisampleEXT:
	jmp *slot_glFramebufferTexture2DMultisampleEXT(%rip)
lazy_glFramebufferTexture2DMultisampleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTexture2DMultisampleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTexture2DMultisampleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTexture2DMultisampleEXT, .-glFramebufferTexture2DMultisampleEXT
.p2align 4
.globl glFramebufferTexture2DMultisampleIMG
.type glFramebufferTexture2DMultisampleIMG, @function
glFramebufferTexture2DMultisampleIMG:
	jmp *slot_glFramebufferTexture2DMultisampleIMG(%rip)
lazy_glFramebufferTexture2DMultisampleIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTexture2DMultisampleIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTexture2DMultisampleIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTexture2DMultisampleIMG, .-glFramebufferTexture2DMultisampleIMG
.p2align 4
.globl glFramebufferTexture3DOES
.type glFramebufferTexture3DOES, @function
glFramebufferTexture3DOES:
	jmp *slot_glFramebufferTexture3DOES(%rip)
lazy_glFramebufferTexture3DOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTexture3DOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTexture3DOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTexture3DOES, .-glFramebufferTexture3DOES
.p2align 4
.globl glFramebufferTextureEXT
.type glFramebufferTextureEXT, @function
glFramebufferTextureEXT:
	jmp *slot_glFramebufferTextureEXT(%rip)
lazy_glFramebufferTextureEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTextureEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTextureEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTextureEXT, .-glFramebufferTextureEXT
.p2align 4
.globl glFramebufferTextureLayerDownsampleIMG
.type glFramebufferTextureLayerDownsampleIMG, @function
glFramebufferTextureLayerDownsampleIMG:
	jmp *slot_glFramebufferTextureLayerDownsampleIMG(%rip)
lazy_glFramebufferTextureLayerDownsampleIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTextureLayerDownsampleIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTextureLayerDownsampleIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTextureLayerDownsampleIMG, .-glFramebufferTextureLayerDownsampleIMG
.p2align 4
.globl glFramebufferTextureMultisampleMultiviewOVR
.type glFramebufferTextureMultisampleMultiviewOVR, @function
glFramebufferTextureMultisampleMultiviewOVR:
	jmp *slot_glFramebufferTextureMultisampleMultiviewOVR(%rip)
lazy_glFramebufferTextureMultisampleMultiviewOVR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTextureMultisampleMultiviewOVR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTextureMultisampleMultiviewOVR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTextureMultisampleMultiviewOVR, .-glFramebufferTextureMultisampleMultiviewOVR
.p2align 4
.globl glFramebufferTextureMultiviewOVR
.type glFramebufferTextureMultiviewOVR, @function
glFramebufferTextureMultiviewOVR:
	jmp *slot_glFramebufferTextureMultiviewOVR(%rip)
lazy_glFramebufferTextureMultiviewOVR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTextureMultiviewOVR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTextureMultiviewOVR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTextureMultiviewOVR, .-glFramebufferTextureMultiviewOVR
.p2align 4
.globl glFramebufferTextureOES
.type glFramebufferTextureOES, @function
glFramebufferTextureOES:
	jmp *slot_glFramebufferTextureOES(%rip)
lazy_glFramebufferTextureOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glFramebufferTextureOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glFramebufferTextureOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glFramebufferTextureOES, .-glFramebufferTextureOES
.p2align 4
.globl glGenFencesNV
.type glGenFencesNV, @function
glGenFencesNV:
	jmp *slot_glGenFencesNV(%rip)
lazy_glGenFencesNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenFencesNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenFencesNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenFencesNV, .-glGenFencesNV
.p2align 4
.globl glGenPathsNV
.type glGenPathsNV, @function
glGenPathsNV:
	jmp *slot_glGenPathsNV(%rip)
lazy_glGenPathsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenPathsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenPathsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenPathsNV, .-glGenPathsNV
.p2align 4
.globl glGenPerfMonitorsAMD
.type glGenPerfMonitorsAMD, @function
glGenPerfMonitorsAMD:
	jmp *slot_glGenPerfMonitorsAMD(%rip)
lazy_glGenPerfMonitorsAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenPerfMonitorsAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenPerfMonitorsAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenPerfMonitorsAMD, .-glGenPerfMonitorsAMD
.p2align 4
.globl glGenProgramPipelines
.type glGenProgramPipelines, @function
glGenProgramPipelines:
	jmp *slot_glGenProgramPipelines(%rip)
lazy_glGenProgramPipelines:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenProgramPipelines(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenProgramPipelines(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenProgramPipelines, .-glGenProgramPipelines
.p2align 4
.globl glGenProgramPipelinesEXT
.type glGenProgramPipelinesEXT, @function
glGenProgramPipelinesEXT:
	jmp *slot_glGenProgramPipelinesEXT(%rip)
lazy_glGenProgramPipelinesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenProgramPipelinesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenProgramPipelinesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenProgramPipelinesEXT, .-glGenProgramPipelinesEXT
.p2align 4
.globl glGenQueriesEXT
.type glGenQueriesEXT, @function
glGenQueriesEXT:
	jmp *slot_glGenQueriesEXT(%rip)
lazy_glGenQueriesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenQueriesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenQueriesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenQueriesEXT, .-glGenQueriesEXT
.p2align 4
.globl glGenSemaphoresEXT
.type glGenSemaphoresEXT, @function
glGenSemaphoresEXT:
	jmp *slot_glGenSemaphoresEXT(%rip)
lazy_glGenSemaphoresEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenSemaphoresEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenSemaphoresEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenSemaphoresEXT, .-glGenSemaphoresEXT
.p2align 4
.globl glGenVertexArraysOES
.type glGenVertexArraysOES, @function
glGenVertexArraysOES:
	jmp *slot_glGenVertexArraysOES(%rip)
lazy_glGenVertexArraysOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGenVertexArraysOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGenVertexArraysOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGenVertexArraysOES, .-glGenVertexArraysOES
.p2align 4
.globl glGetBooleani_v
.type glGetBooleani_v, @function
glGetBooleani_v:
	jmp *slot_glGetBooleani_v(%rip)
lazy_glGetBooleani_v:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetBooleani_v(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetBooleani_v(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetBooleani_v, .-glGetBooleani_v
.p2align 4
.globl glGetBufferPointervOES
.type glGetBufferPointervOES, @function
glGetBufferPointervOES:
	jmp *slot_glGetBufferPointervOES(%rip)
lazy_glGetBufferPointervOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetBufferPointervOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetBufferPointervOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetBufferPointervOES, .-glGetBufferPointervOES
.p2align 4
.globl glGetCoverageModulationTableNV
.type glGetCoverageModulationTableNV, @function
glGetCoverageModulationTableNV:
	jmp *slot_glGetCoverageModulationTableNV(%rip)
lazy_glGetCoverageModulationTableNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetCoverageModulationTableNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetCoverageModulationTableNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetCoverageModulationTableNV, .-glGetCoverageModulationTableNV
.p2align 4
.globl glGetDebugMessageLog
.type glGetDebugMessageLog, @function
glGetDebugMessageLog:
	jmp *slot_glGetDebugMessageLog(%rip)
lazy_glGetDebugMessageLog:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetDebugMessageLog(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetDebugMessageLog(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetDebugMessageLog, .-glGetDebugMessageLog
.p2align 4
.globl glGetDebugMessageLogKHR
.type glGetDebugMessageLogKHR, @function
glGetDebugMessageLogKHR:
	jmp *slot_glGetDebugMessageLogKHR(%rip)
lazy_glGetDebugMessageLogKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetDebugMessageLogKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetDebugMessageLogKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetDebugMessageLogKHR, .-glGetDebugMessageLogKHR
.p2align 4
.globl glGetDriverControlStringQCOM
.type glGetDriverControlStringQCOM, @function
glGetDriverControlStringQCOM:
	jmp *slot_glGetDriverControlStringQCOM(%rip)
lazy_glGetDriverControlStringQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetDriverControlStringQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetDriverControlStringQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetDriverControlStringQCOM, .-glGetDriverControlStringQCOM
.p2align 4
.globl glGetDriverControlsQCOM
.type glGetDriverControlsQCOM, @function
glGetDriverControlsQCOM:
	jmp *slot_glGetDriverControlsQCOM(%rip)
lazy_glGetDriverControlsQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetDriverControlsQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetDriverControlsQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetDriverControlsQCOM, .-glGetDriverControlsQCOM
.p2align 4
.globl glGetFenceivNV
.type glGetFenceivNV, @function
glGetFenceivNV:
	jmp *slot_glGetFenceivNV(%rip)
lazy_glGetFenceivNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFenceivNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFenceivNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFenceivNV, .-glGetFenceivNV
.p2align 4
.globl glGetFirstPerfQueryIdINTEL
.type glGetFirstPerfQueryIdINTEL, @function
glGetFirstPerfQueryIdINTEL:
	jmp *slot_glGetFirstPerfQueryIdINTEL(%rip)
lazy_glGetFirstPerfQueryIdINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFirstPerfQueryIdINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFirstPerfQueryIdINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFirstPerfQueryIdINTEL, .-glGetFirstPerfQueryIdINTEL
.p2align 4
.globl glGetFloati_vNV
.type glGetFloati_vNV, @function
glGetFloati_vNV:
	jmp *slot_glGetFloati_vNV(%rip)
lazy_glGetFloati_vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFloati_vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFloati_vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFloati_vNV, .-glGetFloati_vNV
.p2align 4
.globl glGetFloati_vOES
.type glGetFloati_vOES, @function
glGetFloati_vOES:
	jmp *slot_glGetFloati_vOES(%rip)
lazy_glGetFloati_vOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFloati_vOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFloati_vOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFloati_vOES, .-glGetFloati_vOES
.p2align 4
.globl glGetFragDataIndexEXT
.type glGetFragDataIndexEXT, @function
glGetFragDataIndexEXT:
	jmp *slot_glGetFragDataIndexEXT(%rip)
lazy_glGetFragDataIndexEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFragDataIndexEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFragDataIndexEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFragDataIndexEXT, .-glGetFragDataIndexEXT
.p2align 4
.globl glGetFramebufferParameteriv
.type glGetFramebufferParameteriv, @function
glGetFramebufferParameteriv:
	jmp *slot_glGetFramebufferParameteriv(%rip)
lazy_glGetFramebufferParameteriv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFramebufferParameteriv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFramebufferParameteriv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFramebufferParameteriv, .-glGetFramebufferParameteriv
.p2align 4
.globl glGetFramebufferPixelLocalStorageSizeEXT
.type glGetFramebufferPixelLocalStorageSizeEXT, @function
glGetFramebufferPixelLocalStorageSizeEXT:
	jmp *slot_glGetFramebufferPixelLocalStorageSizeEXT(%rip)
lazy_glGetFramebufferPixelLocalStorageSizeEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetFramebufferPixelLocalStorageSizeEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetFramebufferPixelLocalStorageSizeEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetFramebufferPixelLocalStorageSizeEXT, .-glGetFramebufferPixelLocalStorageSizeEXT
.p2align 4
.globl glGetGraphicsResetStatus
.type glGetGraphicsResetStatus, @function
glGetGraphicsResetStatus:
	jmp *slot_glGetGraphicsResetStatus(%rip)
lazy_glGetGraphicsResetStatus:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetGraphicsResetStatus(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetGraphicsResetStatus(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetGraphicsResetStatus, .-glGetGraphicsResetStatus
.p2align 4
.globl glGetGraphicsResetStatusEXT
.type glGetGraphicsResetStatusEXT, @function
glGetGraphicsResetStatusEXT:
	jmp *slot_glGetGraphicsResetStatusEXT(%rip)
lazy_glGetGraphicsResetStatusEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetGraphicsResetStatusEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetGraphicsResetStatusEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetGraphicsResetStatusEXT, .-glGetGraphicsResetStatusEXT
.p2align 4
.globl glGetGraphicsResetStatusKHR
.type glGetGraphicsResetStatusKHR, @function
glGetGraphicsResetStatusKHR:
	jmp *slot_glGetGraphicsResetStatusKHR(%rip)
lazy_glGetGraphicsResetStatusKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetGraphicsResetStatusKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetGraphicsResetStatusKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetGraphicsResetStatusKHR, .-glGetGraphicsResetStatusKHR
.p2align 4
.globl glGetImageHandleNV
.type glGetImageHandleNV, @function
glGetImageHandleNV:
	jmp *slot_glGetImageHandleNV(%rip)
lazy_glGetImageHandleNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetImageHandleNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetImageHandleNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetImageHandleNV, .-glGetImageHandleNV
.p2align 4
.globl glGetInteger64vAPPLE
.type glGetInteger64vAPPLE, @function
glGetInteger64vAPPLE:
	jmp *slot_glGetInteger64vAPPLE(%rip)
lazy_glGetInteger64vAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetInteger64vAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetInteger64vAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetInteger64vAPPLE, .-glGetInteger64vAPPLE
.p2align 4
.globl glGetIntegeri_vEXT
.type glGetIntegeri_vEXT, @function
glGetIntegeri_vEXT:
	jmp *slot_glGetIntegeri_vEXT(%rip)
lazy_glGetIntegeri_vEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetIntegeri_vEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetIntegeri_vEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetIntegeri_vEXT, .-glGetIntegeri_vEXT
.p2align 4
.globl glGetInternalformatSampleivNV
.type glGetInternalformatSampleivNV, @function
glGetInternalformatSampleivNV:
	jmp *slot_glGetInternalformatSampleivNV(%rip)
lazy_glGetInternalformatSampleivNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetInternalformatSampleivNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetInternalformatSampleivNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetInternalformatSampleivNV, .-glGetInternalformatSampleivNV
.p2align 4
.globl glGetMemoryObjectParameterivEXT
.type glGetMemoryObjectParameterivEXT, @function
glGetMemoryObjectParameterivEXT:
	jmp *slot_glGetMemoryObjectParameterivEXT(%rip)
lazy_glGetMemoryObjectParameterivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetMemoryObjectParameterivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetMemoryObjectParameterivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetMemoryObjectParameterivEXT, .-glGetMemoryObjectParameterivEXT
.p2align 4
.globl glGetMultisamplefv
.type glGetMultisamplefv, @function
glGetMultisamplefv:
	jmp *slot_glGetMultisamplefv(%rip)
lazy_glGetMultisamplefv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetMultisamplefv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetMultisamplefv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetMultisamplefv, .-glGetMultisamplefv
.p2align 4
.globl glGetNextPerfQueryIdINTEL
.type glGetNextPerfQueryIdINTEL, @function
glGetNextPerfQueryIdINTEL:
	jmp *slot_glGetNextPerfQueryIdINTEL(%rip)
lazy_glGetNextPerfQueryIdINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetNextPerfQueryIdINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetNextPerfQueryIdINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetNextPerfQueryIdINTEL, .-glGetNextPerfQueryIdINTEL
.p2align 4
.globl glGetObjectLabel
.type glGetObjectLabel, @function
glGetObjectLabel:
	jmp *slot_glGetObjectLabel(%rip)
lazy_glGetObjectLabel:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetObjectLabel(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetObjectLabel(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetObjectLabel, .-glGetObjectLabel
.p2align 4
.globl glGetObjectLabelEXT
.type glGetObjectLabelEXT, @function
glGetObjectLabelEXT:
	jmp *slot_glGetObjectLabelEXT(%rip)
lazy_glGetObjectLabelEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetObjectLabelEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetObjectLabelEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetObjectLabelEXT, .-glGetObjectLabelEXT
.p2align 4
.globl glGetObjectLabelKHR
.type glGetObjectLabelKHR, @function
glGetObjectLabelKHR:
	jmp *slot_glGetObjectLabelKHR(%rip)
lazy_glGetObjectLabelKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetObjectLabelKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetObjectLabelKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetObjectLabelKHR, .-glGetObjectLabelKHR
.p2align 4
.globl glGetObjectPtrLabel
.type glGetObjectPtrLabel, @function
glGetObjectPtrLabel:
	jmp *slot_glGetObjectPtrLabel(%rip)
lazy_glGetObjectPtrLabel:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetObjectPtrLabel(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetObjectPtrLabel(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetObjectPtrLabel, .-glGetObjectPtrLabel
.p2align 4
.globl glGetObjectPtrLabelKHR
.type glGetObjectPtrLabelKHR, @function
glGetObjectPtrLabelKHR:
	jmp *slot_glGetObjectPtrLabelKHR(%rip)
lazy_glGetObjectPtrLabelKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetObjectPtrLabelKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetObjectPtrLabelKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetObjectPtrLabelKHR, .-glGetObjectPtrLabelKHR
.p2align 4
.globl glGetPathCommandsNV
.type glGetPathCommandsNV, @function
glGetPathCommandsNV:
	jmp *slot_glGetPathCommandsNV(%rip)
lazy_glGetPathCommandsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathCommandsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathCommandsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathCommandsNV, .-glGetPathCommandsNV
.p2align 4
.globl glGetPathCoordsNV
.type glGetPathCoordsNV, @function
glGetPathCoordsNV:
	jmp *slot_glGetPathCoordsNV(%rip)
lazy_glGetPathCoordsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathCoordsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathCoordsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathCoordsNV, .-glGetPathCoordsNV
.p2align 4
.globl glGetPathDashArrayNV
.type glGetPathDashArrayNV, @function
glGetPathDashArrayNV:
	jmp *slot_glGetPathDashArrayNV(%rip)
lazy_glGetPathDashArrayNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathDashArrayNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathDashArrayNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathDashArrayNV, .-glGetPathDashArrayNV
.p2align 4
.globl glGetPathLengthNV
.type glGetPathLengthNV, @function
glGetPathLengthNV:
	jmp *slot_glGetPathLengthNV(%rip)
lazy_glGetPathLengthNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathLengthNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathLengthNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathLengthNV, .-glGetPathLengthNV
.p2align 4
.globl glGetPathMetricRangeNV
.type glGetPathMetricRangeNV, @function
glGetPathMetricRangeNV:
	jmp *slot_glGetPathMetricRangeNV(%rip)
lazy_glGetPathMetricRangeNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathMetricRangeNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathMetricRangeNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathMetricRangeNV, .-glGetPathMetricRangeNV
.p2align 4
.globl glGetPathMetricsNV
.type glGetPathMetricsNV, @function
glGetPathMetricsNV:
	jmp *slot_glGetPathMetricsNV(%rip)
lazy_glGetPathMetricsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathMetricsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathMetricsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathMetricsNV, .-glGetPathMetricsNV
.p2align 4
.globl glGetPathParameterfvNV
.type glGetPathParameterfvNV, @function
glGetPathParameterfvNV:
	jmp *slot_glGetPathParameterfvNV(%rip)
lazy_glGetPathParameterfvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathParameterfvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathParameterfvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathParameterfvNV, .-glGetPathParameterfvNV
.p2align 4
.globl glGetPathParameterivNV
.type glGetPathParameterivNV, @function
glGetPathParameterivNV:
	jmp *slot_glGetPathParameterivNV(%rip)
lazy_glGetPathParameterivNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathParameterivNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathParameterivNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathParameterivNV, .-glGetPathParameterivNV
.p2align 4
.globl glGetPathSpacingNV
.type glGetPathSpacingNV, @function
glGetPathSpacingNV:
	jmp *slot_glGetPathSpacingNV(%rip)
lazy_glGetPathSpacingNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPathSpacingNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPathSpacingNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPathSpacingNV, .-glGetPathSpacingNV
.p2align 4
.globl glGetPerfCounterInfoINTEL
.type glGetPerfCounterInfoINTEL, @function
glGetPerfCounterInfoINTEL:
	jmp *slot_glGetPerfCounterInfoINTEL(%rip)
lazy_glGetPerfCounterInfoINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfCounterInfoINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfCounterInfoINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfCounterInfoINTEL, .-glGetPerfCounterInfoINTEL
.p2align 4
.globl glGetPerfMonitorCounterDataAMD
.type glGetPerfMonitorCounterDataAMD, @function
glGetPerfMonitorCounterDataAMD:
	jmp *slot_glGetPerfMonitorCounterDataAMD(%rip)
lazy_glGetPerfMonitorCounterDataAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfMonitorCounterDataAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfMonitorCounterDataAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfMonitorCounterDataAMD, .-glGetPerfMonitorCounterDataAMD
.p2align 4
.globl glGetPerfMonitorCounterInfoAMD
.type glGetPerfMonitorCounterInfoAMD, @function
glGetPerfMonitorCounterInfoAMD:
	jmp *slot_glGetPerfMonitorCounterInfoAMD(%rip)
lazy_glGetPerfMonitorCounterInfoAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfMonitorCounterInfoAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfMonitorCounterInfoAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfMonitorCounterInfoAMD, .-glGetPerfMonitorCounterInfoAMD
.p2align 4
.globl glGetPerfMonitorCounterStringAMD
.type glGetPerfMonitorCounterStringAMD, @function
glGetPerfMonitorCounterStringAMD:
	jmp *slot_glGetPerfMonitorCounterStringAMD(%rip)
lazy_glGetPerfMonitorCounterStringAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfMonitorCounterStringAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfMonitorCounterStringAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfMonitorCounterStringAMD, .-glGetPerfMonitorCounterStringAMD
.p2align 4
.globl glGetPerfMonitorCountersAMD
.type glGetPerfMonitorCountersAMD, @function
glGetPerfMonitorCountersAMD:
	jmp *slot_glGetPerfMonitorCountersAMD(%rip)
lazy_glGetPerfMonitorCountersAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfMonitorCountersAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfMonitorCountersAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfMonitorCountersAMD, .-glGetPerfMonitorCountersAMD
.p2align 4
.globl glGetPerfMonitorGroupStringAMD
.type glGetPerfMonitorGroupStringAMD, @function
glGetPerfMonitorGroupStringAMD:
	jmp *slot_glGetPerfMonitorGroupStringAMD(%rip)
lazy_glGetPerfMonitorGroupStringAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfMonitorGroupStringAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfMonitorGroupStringAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfMonitorGroupStringAMD, .-glGetPerfMonitorGroupStringAMD
.p2align 4
.globl glGetPerfMonitorGroupsAMD
.type glGetPerfMonitorGroupsAMD, @function
glGetPerfMonitorGroupsAMD:
	jmp *slot_glGetPerfMonitorGroupsAMD(%rip)
lazy_glGetPerfMonitorGroupsAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfMonitorGroupsAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfMonitorGroupsAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfMonitorGroupsAMD, .-glGetPerfMonitorGroupsAMD
.p2align 4
.globl glGetPerfQueryDataINTEL
.type glGetPerfQueryDataINTEL, @function
glGetPerfQueryDataINTEL:
	jmp *slot_glGetPerfQueryDataINTEL(%rip)
lazy_glGetPerfQueryDataINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfQueryDataINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfQueryDataINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfQueryDataINTEL, .-glGetPerfQueryDataINTEL
.p2align 4
.globl glGetPerfQueryIdByNameINTEL
.type glGetPerfQueryIdByNameINTEL, @function
glGetPerfQueryIdByNameINTEL:
	jmp *slot_glGetPerfQueryIdByNameINTEL(%rip)
lazy_glGetPerfQueryIdByNameINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfQueryIdByNameINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfQueryIdByNameINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfQueryIdByNameINTEL, .-glGetPerfQueryIdByNameINTEL
.p2align 4
.globl glGetPerfQueryInfoINTEL
.type glGetPerfQueryInfoINTEL, @function
glGetPerfQueryInfoINTEL:
	jmp *slot_glGetPerfQueryInfoINTEL(%rip)
lazy_glGetPerfQueryInfoINTEL:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPerfQueryInfoINTEL(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPerfQueryInfoINTEL(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPerfQueryInfoINTEL, .-glGetPerfQueryInfoINTEL
.p2align 4
.globl glGetPointerv
.type glGetPointerv, @function
glGetPointerv:
	jmp *slot_glGetPointerv(%rip)
lazy_glGetPointerv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPointerv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPointerv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPointerv, .-glGetPointerv
.p2align 4
.globl glGetPointervKHR
.type glGetPointervKHR, @function
glGetPointervKHR:
	jmp *slot_glGetPointervKHR(%rip)
lazy_glGetPointervKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetPointervKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetPointervKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetPointervKHR, .-glGetPointervKHR
.p2align 4
.globl glGetProgramBinaryOES
.type glGetProgramBinaryOES, @function
glGetProgramBinaryOES:
	jmp *slot_glGetProgramBinaryOES(%rip)
lazy_glGetProgramBinaryOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramBinaryOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramBinaryOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramBinaryOES, .-glGetProgramBinaryOES
.p2align 4
.globl glGetProgramInterfaceiv
.type glGetProgramInterfaceiv, @function
glGetProgramInterfaceiv:
	jmp *slot_glGetProgramInterfaceiv(%rip)
lazy_glGetProgramInterfaceiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramInterfaceiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramInterfaceiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramInterfaceiv, .-glGetProgramInterfaceiv
.p2align 4
.globl glGetProgramPipelineInfoLog
.type glGetProgramPipelineInfoLog, @function
glGetProgramPipelineInfoLog:
	jmp *slot_glGetProgramPipelineInfoLog(%rip)
lazy_glGetProgramPipelineInfoLog:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramPipelineInfoLog(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramPipelineInfoLog(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramPipelineInfoLog, .-glGetProgramPipelineInfoLog
.p2align 4
.globl glGetProgramPipelineInfoLogEXT
.type glGetProgramPipelineInfoLogEXT, @function
glGetProgramPipelineInfoLogEXT:
	jmp *slot_glGetProgramPipelineInfoLogEXT(%rip)
lazy_glGetProgramPipelineInfoLogEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramPipelineInfoLogEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramPipelineInfoLogEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramPipelineInfoLogEXT, .-glGetProgramPipelineInfoLogEXT
.p2align 4
.globl glGetProgramPipelineiv
.type glGetProgramPipelineiv, @function
glGetProgramPipelineiv:
	jmp *slot_glGetProgramPipelineiv(%rip)
lazy_glGetProgramPipelineiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramPipelineiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramPipelineiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramPipelineiv, .-glGetProgramPipelineiv
.p2align 4
.globl glGetProgramPipelineivEXT
.type glGetProgramPipelineivEXT, @function
glGetProgramPipelineivEXT:
	jmp *slot_glGetProgramPipelineivEXT(%rip)
lazy_glGetProgramPipelineivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramPipelineivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramPipelineivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramPipelineivEXT, .-glGetProgramPipelineivEXT
.p2align 4
.globl glGetProgramResourceIndex
.type glGetProgramResourceIndex, @function
glGetProgramResourceIndex:
	jmp *slot_glGetProgramResourceIndex(%rip)
lazy_glGetProgramResourceIndex:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramResourceIndex(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramResourceIndex(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramResourceIndex, .-glGetProgramResourceIndex
.p2align 4
.globl glGetProgramResourceLocation
.type glGetProgramResourceLocation, @function
glGetProgramResourceLocation:
	jmp *slot_glGetProgramResourceLocation(%rip)
lazy_glGetProgramResourceLocation:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramResourceLocation(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramResourceLocation(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramResourceLocation, .-glGetProgramResourceLocation
.p2align 4
.globl glGetProgramResourceLocationIndexEXT
.type glGetProgramResourceLocationIndexEXT, @function
glGetProgramResourceLocationIndexEXT:
	jmp *slot_glGetProgramResourceLocationIndexEXT(%rip)
lazy_glGetProgramResourceLocationIndexEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramResourceLocationIndexEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramResourceLocationIndexEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramResourceLocationIndexEXT, .-glGetProgramResourceLocationIndexEXT
.p2align 4
.globl glGetProgramResourceName
.type glGetProgramResourceName, @function
glGetProgramResourceName:
	jmp *slot_glGetProgramResourceName(%rip)
lazy_glGetProgramResourceName:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramResourceName(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramResourceName(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramResourceName, .-glGetProgramResourceName
.p2align 4
.globl glGetProgramResourcefvNV
.type glGetProgramResourcefvNV, @function
glGetProgramResourcefvNV:
	jmp *slot_glGetProgramResourcefvNV(%rip)
lazy_glGetProgramResourcefvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramResourcefvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramResourcefvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramResourcefvNV, .-glGetProgramResourcefvNV
.p2align 4
.globl glGetProgramResourceiv
.type glGetProgramResourceiv, @function
glGetProgramResourceiv:
	jmp *slot_glGetProgramResourceiv(%rip)
lazy_glGetProgramResourceiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetProgramResourceiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetProgramResourceiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetProgramResourceiv, .-glGetProgramResourceiv
.p2align 4
.globl glGetQueryObjecti64vEXT
.type glGetQueryObjecti64vEXT, @function
glGetQueryObjecti64vEXT:
	jmp *slot_glGetQueryObjecti64vEXT(%rip)
lazy_glGetQueryObjecti64vEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetQueryObjecti64vEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetQueryObjecti64vEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetQueryObjecti64vEXT, .-glGetQueryObjecti64vEXT
.p2align 4
.globl glGetQueryObjectivEXT
.type glGetQueryObjectivEXT, @function
glGetQueryObjectivEXT:
	jmp *slot_glGetQueryObjectivEXT(%rip)
lazy_glGetQueryObjectivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetQueryObjectivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetQueryObjectivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetQueryObjectivEXT, .-glGetQueryObjectivEXT
.p2align 4
.globl glGetQueryObjectui64vEXT
.type glGetQueryObjectui64vEXT, @function
glGetQueryObjectui64vEXT:
	jmp *slot_glGetQueryObjectui64vEXT(%rip)
lazy_glGetQueryObjectui64vEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetQueryObjectui64vEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetQueryObjectui64vEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetQueryObjectui64vEXT, .-glGetQueryObjectui64vEXT
.p2align 4
.globl glGetQueryObjectuivEXT
.type glGetQueryObjectuivEXT, @function
glGetQueryObjectuivEXT:
	jmp *slot_glGetQueryObjectuivEXT(%rip)
lazy_glGetQueryObjectuivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetQueryObjectuivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetQueryObjectuivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetQueryObjectuivEXT, .-glGetQueryObjectuivEXT
.p2align 4
.globl glGetQueryivEXT
.type glGetQueryivEXT, @function
glGetQueryivEXT:
	jmp *slot_glGetQueryivEXT(%rip)
lazy_glGetQueryivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetQueryivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetQueryivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetQueryivEXT, .-glGetQueryivEXT
.p2align 4
.globl glGetSamplerParameterIiv
.type glGetSamplerParameterIiv, @function
glGetSamplerParameterIiv:
	jmp *slot_glGetSamplerParameterIiv(%rip)
lazy_glGetSamplerParameterIiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSamplerParameterIiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSamplerParameterIiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSamplerParameterIiv, .-glGetSamplerParameterIiv
.p2align 4
.globl glGetSamplerParameterIivEXT
.type glGetSamplerParameterIivEXT, @function
glGetSamplerParameterIivEXT:
	jmp *slot_glGetSamplerParameterIivEXT(%rip)
lazy_glGetSamplerParameterIivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSamplerParameterIivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSamplerParameterIivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSamplerParameterIivEXT, .-glGetSamplerParameterIivEXT
.p2align 4
.globl glGetSamplerParameterIivOES
.type glGetSamplerParameterIivOES, @function
glGetSamplerParameterIivOES:
	jmp *slot_glGetSamplerParameterIivOES(%rip)
lazy_glGetSamplerParameterIivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSamplerParameterIivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSamplerParameterIivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSamplerParameterIivOES, .-glGetSamplerParameterIivOES
.p2align 4
.globl glGetSamplerParameterIuiv
.type glGetSamplerParameterIuiv, @function
glGetSamplerParameterIuiv:
	jmp *slot_glGetSamplerParameterIuiv(%rip)
lazy_glGetSamplerParameterIuiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSamplerParameterIuiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSamplerParameterIuiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSamplerParameterIuiv, .-glGetSamplerParameterIuiv
.p2align 4
.globl glGetSamplerParameterIuivEXT
.type glGetSamplerParameterIuivEXT, @function
glGetSamplerParameterIuivEXT:
	jmp *slot_glGetSamplerParameterIuivEXT(%rip)
lazy_glGetSamplerParameterIuivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSamplerParameterIuivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSamplerParameterIuivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSamplerParameterIuivEXT, .-glGetSamplerParameterIuivEXT
.p2align 4
.globl glGetSamplerParameterIuivOES
.type glGetSamplerParameterIuivOES, @function
glGetSamplerParameterIuivOES:
	jmp *slot_glGetSamplerParameterIuivOES(%rip)
lazy_glGetSamplerParameterIuivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSamplerParameterIuivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSamplerParameterIuivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSamplerParameterIuivOES, .-glGetSamplerParameterIuivOES
.p2align 4
.globl glGetSemaphoreParameterui64vEXT
.type glGetSemaphoreParameterui64vEXT, @function
glGetSemaphoreParameterui64vEXT:
	jmp *slot_glGetSemaphoreParameterui64vEXT(%rip)
lazy_glGetSemaphoreParameterui64vEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSemaphoreParameterui64vEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSemaphoreParameterui64vEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSemaphoreParameterui64vEXT, .-glGetSemaphoreParameterui64vEXT
.p2align 4
.globl glGetStringi
.type glGetStringi, @function
glGetStringi:
	jmp *slot_glGetStringi(%rip)
lazy_glGetStringi:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetStringi(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetStringi(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetStringi, .-glGetStringi
.p2align 4
.globl glGetSyncivAPPLE
.type glGetSyncivAPPLE, @function
glGetSyncivAPPLE:
	jmp *slot_glGetSyncivAPPLE(%rip)
lazy_glGetSyncivAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetSyncivAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetSyncivAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetSyncivAPPLE, .-glGetSyncivAPPLE
.p2align 4
.globl glGetTexLevelParameterfv
.type glGetTexLevelParameterfv, @function
glGetTexLevelParameterfv:
	jmp *slot_glGetTexLevelParameterfv(%rip)
lazy_glGetTexLevelParameterfv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexLevelParameterfv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexLevelParameterfv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexLevelParameterfv, .-glGetTexLevelParameterfv
.p2align 4
.globl glGetTexLevelParameteriv
.type glGetTexLevelParameteriv, @function
glGetTexLevelParameteriv:
	jmp *slot_glGetTexLevelParameteriv(%rip)
lazy_glGetTexLevelParameteriv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexLevelParameteriv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexLevelParameteriv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexLevelParameteriv, .-glGetTexLevelParameteriv
.p2align 4
.globl glGetTexParameterIiv
.type glGetTexParameterIiv, @function
glGetTexParameterIiv:
	jmp *slot_glGetTexParameterIiv(%rip)
lazy_glGetTexParameterIiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexParameterIiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexParameterIiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexParameterIiv, .-glGetTexParameterIiv
.p2align 4
.globl glGetTexParameterIivEXT
.type glGetTexParameterIivEXT, @function
glGetTexParameterIivEXT:
	jmp *slot_glGetTexParameterIivEXT(%rip)
lazy_glGetTexParameterIivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexParameterIivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexParameterIivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexParameterIivEXT, .-glGetTexParameterIivEXT
.p2align 4
.globl glGetTexParameterIivOES
.type glGetTexParameterIivOES, @function
glGetTexParameterIivOES:
	jmp *slot_glGetTexParameterIivOES(%rip)
lazy_glGetTexParameterIivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexParameterIivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexParameterIivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexParameterIivOES, .-glGetTexParameterIivOES
.p2align 4
.globl glGetTexParameterIuiv
.type glGetTexParameterIuiv, @function
glGetTexParameterIuiv:
	jmp *slot_glGetTexParameterIuiv(%rip)
lazy_glGetTexParameterIuiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexParameterIuiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexParameterIuiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexParameterIuiv, .-glGetTexParameterIuiv
.p2align 4
.globl glGetTexParameterIuivEXT
.type glGetTexParameterIuivEXT, @function
glGetTexParameterIuivEXT:
	jmp *slot_glGetTexParameterIuivEXT(%rip)
lazy_glGetTexParameterIuivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexParameterIuivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexParameterIuivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexParameterIuivEXT, .-glGetTexParameterIuivEXT
.p2align 4
.globl glGetTexParameterIuivOES
.type glGetTexParameterIuivOES, @function
glGetTexParameterIuivOES:
	jmp *slot_glGetTexParameterIuivOES(%rip)
lazy_glGetTexParameterIuivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTexParameterIuivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTexParameterIuivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTexParameterIuivOES, .-glGetTexParameterIuivOES
.p2align 4
.globl glGetTextureHandleIMG
.type glGetTextureHandleIMG, @function
glGetTextureHandleIMG:
	jmp *slot_glGetTextureHandleIMG(%rip)
lazy_glGetTextureHandleIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTextureHandleIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTextureHandleIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTextureHandleIMG, .-glGetTextureHandleIMG
.p2align 4
.globl glGetTextureHandleNV
.type glGetTextureHandleNV, @function
glGetTextureHandleNV:
	jmp *slot_glGetTextureHandleNV(%rip)
lazy_glGetTextureHandleNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTextureHandleNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTextureHandleNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTextureHandleNV, .-glGetTextureHandleNV
.p2align 4
.globl glGetTextureSamplerHandleIMG
.type glGetTextureSamplerHandleIMG, @function
glGetTextureSamplerHandleIMG:
	jmp *slot_glGetTextureSamplerHandleIMG(%rip)
lazy_glGetTextureSamplerHandleIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTextureSamplerHandleIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTextureSamplerHandleIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTextureSamplerHandleIMG, .-glGetTextureSamplerHandleIMG
.p2align 4
.globl glGetTextureSamplerHandleNV
.type glGetTextureSamplerHandleNV, @function
glGetTextureSamplerHandleNV:
	jmp *slot_glGetTextureSamplerHandleNV(%rip)
lazy_glGetTextureSamplerHandleNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTextureSamplerHandleNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTextureSamplerHandleNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTextureSamplerHandleNV, .-glGetTextureSamplerHandleNV
.p2align 4
.globl glGetTranslatedShaderSourceANGLE
.type glGetTranslatedShaderSourceANGLE, @function
glGetTranslatedShaderSourceANGLE:
	jmp *slot_glGetTranslatedShaderSourceANGLE(%rip)
lazy_glGetTranslatedShaderSourceANGLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetTranslatedShaderSourceANGLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetTranslatedShaderSourceANGLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetTranslatedShaderSourceANGLE, .-glGetTranslatedShaderSourceANGLE
.p2align 4
.globl glGetUniformi64vNV
.type glGetUniformi64vNV, @function
glGetUniformi64vNV:
	jmp *slot_glGetUniformi64vNV(%rip)
lazy_glGetUniformi64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetUniformi64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetUniformi64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetUniformi64vNV, .-glGetUniformi64vNV
.p2align 4
.globl glGetUnsignedBytei_vEXT
.type glGetUnsignedBytei_vEXT, @function
glGetUnsignedBytei_vEXT:
	jmp *slot_glGetUnsignedBytei_vEXT(%rip)
lazy_glGetUnsignedBytei_vEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetUnsignedBytei_vEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetUnsignedBytei_vEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetUnsignedBytei_vEXT, .-glGetUnsignedBytei_vEXT
.p2align 4
.globl glGetUnsignedBytevEXT
.type glGetUnsignedBytevEXT, @function
glGetUnsignedBytevEXT:
	jmp *slot_glGetUnsignedBytevEXT(%rip)
lazy_glGetUnsignedBytevEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetUnsignedBytevEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetUnsignedBytevEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetUnsignedBytevEXT, .-glGetUnsignedBytevEXT
.p2align 4
.globl glGetVkProcAddrNV
.type glGetVkProcAddrNV, @function
glGetVkProcAddrNV:
	jmp *slot_glGetVkProcAddrNV(%rip)
lazy_glGetVkProcAddrNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetVkProcAddrNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetVkProcAddrNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetVkProcAddrNV, .-glGetVkProcAddrNV
.p2align 4
.globl glGetnUniformfv
.type glGetnUniformfv, @function
glGetnUniformfv:
	jmp *slot_glGetnUniformfv(%rip)
lazy_glGetnUniformfv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformfv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformfv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformfv, .-glGetnUniformfv
.p2align 4
.globl glGetnUniformfvEXT
.type glGetnUniformfvEXT, @function
glGetnUniformfvEXT:
	jmp *slot_glGetnUniformfvEXT(%rip)
lazy_glGetnUniformfvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformfvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformfvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformfvEXT, .-glGetnUniformfvEXT
.p2align 4
.globl glGetnUniformfvKHR
.type glGetnUniformfvKHR, @function
glGetnUniformfvKHR:
	jmp *slot_glGetnUniformfvKHR(%rip)
lazy_glGetnUniformfvKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformfvKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformfvKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformfvKHR, .-glGetnUniformfvKHR
.p2align 4
.globl glGetnUniformiv
.type glGetnUniformiv, @function
glGetnUniformiv:
	jmp *slot_glGetnUniformiv(%rip)
lazy_glGetnUniformiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformiv, .-glGetnUniformiv
.p2align 4
.globl glGetnUniformivEXT
.type glGetnUniformivEXT, @function
glGetnUniformivEXT:
	jmp *slot_glGetnUniformivEXT(%rip)
lazy_glGetnUniformivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformivEXT, .-glGetnUniformivEXT
.p2align 4
.globl glGetnUniformivKHR
.type glGetnUniformivKHR, @function
glGetnUniformivKHR:
	jmp *slot_glGetnUniformivKHR(%rip)
lazy_glGetnUniformivKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformivKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformivKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformivKHR, .-glGetnUniformivKHR
.p2align 4
.globl glGetnUniformuiv
.type glGetnUniformuiv, @function
glGetnUniformuiv:
	jmp *slot_glGetnUniformuiv(%rip)
lazy_glGetnUniformuiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformuiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformuiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformuiv, .-glGetnUniformuiv
.p2align 4
.globl glGetnUniformuivKHR
.type glGetnUniformuivKHR, @function
glGetnUniformuivKHR:
	jmp *slot_glGetnUniformuivKHR(%rip)
lazy_glGetnUniformuivKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glGetnUniformuivKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glGetnUniformuivKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glGetnUniformuivKHR, .-glGetnUniformuivKHR
.p2align 4
.globl glImportMemoryFdEXT
.type glImportMemoryFdEXT, @function
glImportMemoryFdEXT:
	jmp *slot_glImportMemoryFdEXT(%rip)
lazy_glImportMemoryFdEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glImportMemoryFdEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glImportMemoryFdEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glImportMemoryFdEXT, .-glImportMemoryFdEXT
.p2align 4
.globl glImportMemoryWin32HandleEXT
.type glImportMemoryWin32HandleEXT, @function
glImportMemoryWin32HandleEXT:
	jmp *slot_glImportMemoryWin32HandleEXT(%rip)
lazy_glImportMemoryWin32HandleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glImportMemoryWin32HandleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glImportMemoryWin32HandleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glImportMemoryWin32HandleEXT, .-glImportMemoryWin32HandleEXT
.p2align 4
.globl glImportMemoryWin32NameEXT
.type glImportMemoryWin32NameEXT, @function
glImportMemoryWin32NameEXT:
	jmp *slot_glImportMemoryWin32NameEXT(%rip)
lazy_glImportMemoryWin32NameEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glImportMemoryWin32NameEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glImportMemoryWin32NameEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glImportMemoryWin32NameEXT, .-glImportMemoryWin32NameEXT
.p2align 4
.globl glImportSemaphoreFdEXT
.type glImportSemaphoreFdEXT, @function
glImportSemaphoreFdEXT:
	jmp *slot_glImportSemaphoreFdEXT(%rip)
lazy_glImportSemaphoreFdEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glImportSemaphoreFdEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glImportSemaphoreFdEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glImportSemaphoreFdEXT, .-glImportSemaphoreFdEXT
.p2align 4
.globl glImportSemaphoreWin32HandleEXT
.type glImportSemaphoreWin32HandleEXT, @function
glImportSemaphoreWin32HandleEXT:
	jmp *slot_glImportSemaphoreWin32HandleEXT(%rip)
lazy_glImportSemaphoreWin32HandleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glImportSemaphoreWin32HandleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glImportSemaphoreWin32HandleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glImportSemaphoreWin32HandleEXT, .-glImportSemaphoreWin32HandleEXT
.p2align 4
.globl glImportSemaphoreWin32NameEXT
.type glImportSemaphoreWin32NameEXT, @function
glImportSemaphoreWin32NameEXT:
	jmp *slot_glImportSemaphoreWin32NameEXT(%rip)
lazy_glImportSemaphoreWin32NameEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glImportSemaphoreWin32NameEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glImportSemaphoreWin32NameEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glImportSemaphoreWin32NameEXT, .-glImportSemaphoreWin32NameEXT
.p2align 4
.globl glInsertEventMarkerEXT
.type glInsertEventMarkerEXT, @function
glInsertEventMarkerEXT:
	jmp *slot_glInsertEventMarkerEXT(%rip)
lazy_glInsertEventMarkerEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glInsertEventMarkerEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glInsertEventMarkerEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glInsertEventMarkerEXT, .-glInsertEventMarkerEXT
.p2align 4
.globl glInterpolatePathsNV
.type glInterpolatePathsNV, @function
glInterpolatePathsNV:
	jmp *slot_glInterpolatePathsNV(%rip)
lazy_glInterpolatePathsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glInterpolatePathsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glInterpolatePathsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glInterpolatePathsNV, .-glInterpolatePathsNV
.p2align 4
.globl glIsEnabledi
.type glIsEnabledi, @function
glIsEnabledi:
	jmp *slot_glIsEnabledi(%rip)
lazy_glIsEnabledi:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsEnabledi(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsEnabledi(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsEnabledi, .-glIsEnabledi
.p2align 4
.globl glIsEnablediEXT
.type glIsEnablediEXT, @function
glIsEnablediEXT:
	jmp *slot_glIsEnablediEXT(%rip)
lazy_glIsEnablediEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsEnablediEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsEnablediEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsEnablediEXT, .-glIsEnablediEXT
.p2align 4
.globl glIsEnablediNV
.type glIsEnablediNV, @function
glIsEnablediNV:
	jmp *slot_glIsEnablediNV(%rip)
lazy_glIsEnablediNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsEnablediNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsEnablediNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsEnablediNV, .-glIsEnablediNV
.p2align 4
.globl glIsEnablediOES
.type glIsEnablediOES, @function
glIsEnablediOES:
	jmp *slot_glIsEnablediOES(%rip)
lazy_glIsEnablediOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsEnablediOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsEnablediOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsEnablediOES, .-glIsEnablediOES
.p2align 4
.globl glIsFenceNV
.type glIsFenceNV, @function
glIsFenceNV:
	jmp *slot_glIsFenceNV(%rip)
lazy_glIsFenceNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsFenceNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsFenceNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsFenceNV, .-glIsFenceNV
.p2align 4
.globl glIsImageHandleResidentNV
.type glIsImageHandleResidentNV, @function
glIsImageHandleResidentNV:
	jmp *slot_glIsImageHandleResidentNV(%rip)
lazy_glIsImageHandleResidentNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsImageHandleResidentNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsImageHandleResidentNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsImageHandleResidentNV, .-glIsImageHandleResidentNV
.p2align 4
.globl glIsMemoryObjectEXT
.type glIsMemoryObjectEXT, @function
glIsMemoryObjectEXT:
	jmp *slot_glIsMemoryObjectEXT(%rip)
lazy_glIsMemoryObjectEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsMemoryObjectEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsMemoryObjectEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsMemoryObjectEXT, .-glIsMemoryObjectEXT
.p2align 4
.globl glIsPathNV
.type glIsPathNV, @function
glIsPathNV:
	jmp *slot_glIsPathNV(%rip)
lazy_glIsPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsPathNV, .-glIsPathNV
.p2align 4
.globl glIsPointInFillPathNV
.type glIsPointInFillPathNV, @function
glIsPointInFillPathNV:
	jmp *slot_glIsPointInFillPathNV(%rip)
lazy_glIsPointInFillPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsPointInFillPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsPointInFillPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsPointInFillPathNV, .-glIsPointInFillPathNV
.p2align 4
.globl glIsPointInStrokePathNV
.type glIsPointInStrokePathNV, @function
glIsPointInStrokePathNV:
	jmp *slot_glIsPointInStrokePathNV(%rip)
lazy_glIsPointInStrokePathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsPointInStrokePathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsPointInStrokePathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsPointInStrokePathNV, .-glIsPointInStrokePathNV
.p2align 4
.globl glIsProgramPipeline
.type glIsProgramPipeline, @function
glIsProgramPipeline:
	jmp *slot_glIsProgramPipeline(%rip)
lazy_glIsProgramPipeline:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsProgramPipeline(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsProgramPipeline(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsProgramPipeline, .-glIsProgramPipeline
.p2align 4
.globl glIsProgramPipelineEXT
.type glIsProgramPipelineEXT, @function
glIsProgramPipelineEXT:
	jmp *slot_glIsProgramPipelineEXT(%rip)
lazy_glIsProgramPipelineEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsProgramPipelineEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsProgramPipelineEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsProgramPipelineEXT, .-glIsProgramPipelineEXT
.p2align 4
.globl glIsQueryEXT
.type glIsQueryEXT, @function
glIsQueryEXT:
	jmp *slot_glIsQueryEXT(%rip)
lazy_glIsQueryEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsQueryEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsQueryEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsQueryEXT, .-glIsQueryEXT
.p2align 4
.globl glIsSemaphoreEXT
.type glIsSemaphoreEXT, @function
glIsSemaphoreEXT:
	jmp *slot_glIsSemaphoreEXT(%rip)
lazy_glIsSemaphoreEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsSemaphoreEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsSemaphoreEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsSemaphoreEXT, .-glIsSemaphoreEXT
.p2align 4
.globl glIsSyncAPPLE
.type glIsSyncAPPLE, @function
glIsSyncAPPLE:
	jmp *slot_glIsSyncAPPLE(%rip)
lazy_glIsSyncAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsSyncAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsSyncAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsSyncAPPLE, .-glIsSyncAPPLE
.p2align 4
.globl glIsTextureHandleResidentNV
.type glIsTextureHandleResidentNV, @function
glIsTextureHandleResidentNV:
	jmp *slot_glIsTextureHandleResidentNV(%rip)
lazy_glIsTextureHandleResidentNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsTextureHandleResidentNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsTextureHandleResidentNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsTextureHandleResidentNV, .-glIsTextureHandleResidentNV
.p2align 4
.globl glIsVertexArrayOES
.type glIsVertexArrayOES, @function
glIsVertexArrayOES:
	jmp *slot_glIsVertexArrayOES(%rip)
lazy_glIsVertexArrayOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glIsVertexArrayOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glIsVertexArrayOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glIsVertexArrayOES, .-glIsVertexArrayOES
.p2align 4
.globl glLabelObjectEXT
.type glLabelObjectEXT, @function
glLabelObjectEXT:
	jmp *slot_glLabelObjectEXT(%rip)
lazy_glLabelObjectEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glLabelObjectEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glLabelObjectEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glLabelObjectEXT, .-glLabelObjectEXT
.p2align 4
.globl glMakeImageHandleNonResidentNV
.type glMakeImageHandleNonResidentNV, @function
glMakeImageHandleNonResidentNV:
	jmp *slot_glMakeImageHandleNonResidentNV(%rip)
lazy_glMakeImageHandleNonResidentNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMakeImageHandleNonResidentNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMakeImageHandleNonResidentNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMakeImageHandleNonResidentNV, .-glMakeImageHandleNonResidentNV
.p2align 4
.globl glMakeImageHandleResidentNV
.type glMakeImageHandleResidentNV, @function
glMakeImageHandleResidentNV:
	jmp *slot_glMakeImageHandleResidentNV(%rip)
lazy_glMakeImageHandleResidentNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMakeImageHandleResidentNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMakeImageHandleResidentNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMakeImageHandleResidentNV, .-glMakeImageHandleResidentNV
.p2align 4
.globl glMakeTextureHandleNonResidentNV
.type glMakeTextureHandleNonResidentNV, @function
glMakeTextureHandleNonResidentNV:
	jmp *slot_glMakeTextureHandleNonResidentNV(%rip)
lazy_glMakeTextureHandleNonResidentNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMakeTextureHandleNonResidentNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMakeTextureHandleNonResidentNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMakeTextureHandleNonResidentNV, .-glMakeTextureHandleNonResidentNV
.p2align 4
.globl glMakeTextureHandleResidentNV
.type glMakeTextureHandleResidentNV, @function
glMakeTextureHandleResidentNV:
	jmp *slot_glMakeTextureHandleResidentNV(%rip)
lazy_glMakeTextureHandleResidentNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMakeTextureHandleResidentNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMakeTextureHandleResidentNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMakeTextureHandleResidentNV, .-glMakeTextureHandleResidentNV
.p2align 4
.globl glMapBufferOES
.type glMapBufferOES, @function
glMapBufferOES:
	jmp *slot_glMapBufferOES(%rip)
lazy_glMapBufferOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMapBufferOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMapBufferOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMapBufferOES, .-glMapBufferOES
.p2align 4
.globl glMapBufferRange
.type glMapBufferRange, @function
glMapBufferRange:
	jmp *slot_glMapBufferRange(%rip)
lazy_glMapBufferRange:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMapBufferRange(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMapBufferRange(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMapBufferRange, .-glMapBufferRange
.p2align 4
.globl glMapBufferRangeEXT
.type glMapBufferRangeEXT, @function
glMapBufferRangeEXT:
	jmp *slot_glMapBufferRangeEXT(%rip)
lazy_glMapBufferRangeEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMapBufferRangeEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMapBufferRangeEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMapBufferRangeEXT, .-glMapBufferRangeEXT
.p2align 4
.globl glMatrixFrustumEXT
.type glMatrixFrustumEXT, @function
glMatrixFrustumEXT:
	jmp *slot_glMatrixFrustumEXT(%rip)
lazy_glMatrixFrustumEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixFrustumEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixFrustumEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixFrustumEXT, .-glMatrixFrustumEXT
.p2align 4
.globl glMatrixLoad3x2fNV
.type glMatrixLoad3x2fNV, @function
glMatrixLoad3x2fNV:
	jmp *slot_glMatrixLoad3x2fNV(%rip)
lazy_glMatrixLoad3x2fNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoad3x2fNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoad3x2fNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoad3x2fNV, .-glMatrixLoad3x2fNV
.p2align 4
.globl glMatrixLoad3x3fNV
.type glMatrixLoad3x3fNV, @function
glMatrixLoad3x3fNV:
	jmp *slot_glMatrixLoad3x3fNV(%rip)
lazy_glMatrixLoad3x3fNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoad3x3fNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoad3x3fNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoad3x3fNV, .-glMatrixLoad3x3fNV
.p2align 4
.globl glMatrixLoadIdentityEXT
.type glMatrixLoadIdentityEXT, @function
glMatrixLoadIdentityEXT:
	jmp *slot_glMatrixLoadIdentityEXT(%rip)
lazy_glMatrixLoadIdentityEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoadIdentityEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoadIdentityEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoadIdentityEXT, .-glMatrixLoadIdentityEXT
.p2align 4
.globl glMatrixLoadTranspose3x3fNV
.type glMatrixLoadTranspose3x3fNV, @function
glMatrixLoadTranspose3x3fNV:
	jmp *slot_glMatrixLoadTranspose3x3fNV(%rip)
lazy_glMatrixLoadTranspose3x3fNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoadTranspose3x3fNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoadTranspose3x3fNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoadTranspose3x3fNV, .-glMatrixLoadTranspose3x3fNV
.p2align 4
.globl glMatrixLoadTransposedEXT
.type glMatrixLoadTransposedEXT, @function
glMatrixLoadTransposedEXT:
	jmp *slot_glMatrixLoadTransposedEXT(%rip)
lazy_glMatrixLoadTransposedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoadTransposedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoadTransposedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoadTransposedEXT, .-glMatrixLoadTransposedEXT
.p2align 4
.globl glMatrixLoadTransposefEXT
.type glMatrixLoadTransposefEXT, @function
glMatrixLoadTransposefEXT:
	jmp *slot_glMatrixLoadTransposefEXT(%rip)
lazy_glMatrixLoadTransposefEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoadTransposefEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoadTransposefEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoadTransposefEXT, .-glMatrixLoadTransposefEXT
.p2align 4
.globl glMatrixLoaddEXT
.type glMatrixLoaddEXT, @function
glMatrixLoaddEXT:
	jmp *slot_glMatrixLoaddEXT(%rip)
lazy_glMatrixLoaddEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoaddEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoaddEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoaddEXT, .-glMatrixLoaddEXT
.p2align 4
.globl glMatrixLoadfEXT
.type glMatrixLoadfEXT, @function
glMatrixLoadfEXT:
	jmp *slot_glMatrixLoadfEXT(%rip)
lazy_glMatrixLoadfEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixLoadfEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixLoadfEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixLoadfEXT, .-glMatrixLoadfEXT
.p2align 4
.globl glMatrixMult3x2fNV
.type glMatrixMult3x2fNV, @function
glMatrixMult3x2fNV:
	jmp *slot_glMatrixMult3x2fNV(%rip)
lazy_glMatrixMult3x2fNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMult3x2fNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMult3x2fNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMult3x2fNV, .-glMatrixMult3x2fNV
.p2align 4
.globl glMatrixMult3x3fNV
.type glMatrixMult3x3fNV, @function
glMatrixMult3x3fNV:
	jmp *slot_glMatrixMult3x3fNV(%rip)
lazy_glMatrixMult3x3fNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMult3x3fNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMult3x3fNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMult3x3fNV, .-glMatrixMult3x3fNV
.p2align 4
.globl glMatrixMultTranspose3x3fNV
.type glMatrixMultTranspose3x3fNV, @function
glMatrixMultTranspose3x3fNV:
	jmp *slot_glMatrixMultTranspose3x3fNV(%rip)
lazy_glMatrixMultTranspose3x3fNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMultTranspose3x3fNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMultTranspose3x3fNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMultTranspose3x3fNV, .-glMatrixMultTranspose3x3fNV
.p2align 4
.globl glMatrixMultTransposedEXT
.type glMatrixMultTransposedEXT, @function
glMatrixMultTransposedEXT:
	jmp *slot_glMatrixMultTransposedEXT(%rip)
lazy_glMatrixMultTransposedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMultTransposedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMultTransposedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMultTransposedEXT, .-glMatrixMultTransposedEXT
.p2align 4
.globl glMatrixMultTransposefEXT
.type glMatrixMultTransposefEXT, @function
glMatrixMultTransposefEXT:
	jmp *slot_glMatrixMultTransposefEXT(%rip)
lazy_glMatrixMultTransposefEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMultTransposefEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMultTransposefEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMultTransposefEXT, .-glMatrixMultTransposefEXT
.p2align 4
.globl glMatrixMultdEXT
.type glMatrixMultdEXT, @function
glMatrixMultdEXT:
	jmp *slot_glMatrixMultdEXT(%rip)
lazy_glMatrixMultdEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMultdEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMultdEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMultdEXT, .-glMatrixMultdEXT
.p2align 4
.globl glMatrixMultfEXT
.type glMatrixMultfEXT, @function
glMatrixMultfEXT:
	jmp *slot_glMatrixMultfEXT(%rip)
lazy_glMatrixMultfEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixMultfEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixMultfEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixMultfEXT, .-glMatrixMultfEXT
.p2align 4
.globl glMatrixOrthoEXT
.type glMatrixOrthoEXT, @function
glMatrixOrthoEXT:
	jmp *slot_glMatrixOrthoEXT(%rip)
lazy_glMatrixOrthoEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixOrthoEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixOrthoEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixOrthoEXT, .-glMatrixOrthoEXT
.p2align 4
.globl glMatrixPopEXT
.type glMatrixPopEXT, @function
glMatrixPopEXT:
	jmp *slot_glMatrixPopEXT(%rip)
lazy_glMatrixPopEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixPopEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixPopEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixPopEXT, .-glMatrixPopEXT
.p2align 4
.globl glMatrixPushEXT
.type glMatrixPushEXT, @function
glMatrixPushEXT:
	jmp *slot_glMatrixPushEXT(%rip)
lazy_glMatrixPushEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixPushEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixPushEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixPushEXT, .-glMatrixPushEXT
.p2align 4
.globl glMatrixRotatedEXT
.type glMatrixRotatedEXT, @function
glMatrixRotatedEXT:
	jmp *slot_glMatrixRotatedEXT(%rip)
lazy_glMatrixRotatedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixRotatedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixRotatedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixRotatedEXT, .-glMatrixRotatedEXT
.p2align 4
.globl glMatrixRotatefEXT
.type glMatrixRotatefEXT, @function
glMatrixRotatefEXT:
	jmp *slot_glMatrixRotatefEXT(%rip)
lazy_glMatrixRotatefEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixRotatefEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixRotatefEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixRotatefEXT, .-glMatrixRotatefEXT
.p2align 4
.globl glMatrixScaledEXT
.type glMatrixScaledEXT, @function
glMatrixScaledEXT:
	jmp *slot_glMatrixScaledEXT(%rip)
lazy_glMatrixScaledEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixScaledEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixScaledEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixScaledEXT, .-glMatrixScaledEXT
.p2align 4
.globl glMatrixScalefEXT
.type glMatrixScalefEXT, @function
glMatrixScalefEXT:
	jmp *slot_glMatrixScalefEXT(%rip)
lazy_glMatrixScalefEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixScalefEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixScalefEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixScalefEXT, .-glMatrixScalefEXT
.p2align 4
.globl glMatrixTranslatedEXT
.type glMatrixTranslatedEXT, @function
glMatrixTranslatedEXT:
	jmp *slot_glMatrixTranslatedEXT(%rip)
lazy_glMatrixTranslatedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixTranslatedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixTranslatedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixTranslatedEXT, .-glMatrixTranslatedEXT
.p2align 4
.globl glMatrixTranslatefEXT
.type glMatrixTranslatefEXT, @function
glMatrixTranslatefEXT:
	jmp *slot_glMatrixTranslatefEXT(%rip)
lazy_glMatrixTranslatefEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMatrixTranslatefEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMatrixTranslatefEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMatrixTranslatefEXT, .-glMatrixTranslatefEXT
.p2align 4
.globl glMaxShaderCompilerThreadsKHR
.type glMaxShaderCompilerThreadsKHR, @function
glMaxShaderCompilerThreadsKHR:
	jmp *slot_glMaxShaderCompilerThreadsKHR(%rip)
lazy_glMaxShaderCompilerThreadsKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMaxShaderCompilerThreadsKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMaxShaderCompilerThreadsKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMaxShaderCompilerThreadsKHR, .-glMaxShaderCompilerThreadsKHR
.p2align 4
.globl glMemoryBarrier
.type glMemoryBarrier, @function
glMemoryBarrier:
	jmp *slot_glMemoryBarrier(%rip)
lazy_glMemoryBarrier:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMemoryBarrier(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMemoryBarrier(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMemoryBarrier, .-glMemoryBarrier
.p2align 4
.globl glMemoryBarrierByRegion
.type glMemoryBarrierByRegion, @function
glMemoryBarrierByRegion:
	jmp *slot_glMemoryBarrierByRegion(%rip)
lazy_glMemoryBarrierByRegion:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMemoryBarrierByRegion(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMemoryBarrierByRegion(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMemoryBarrierByRegion, .-glMemoryBarrierByRegion
.p2align 4
.globl glMemoryObjectParameterivEXT
.type glMemoryObjectParameterivEXT, @function
glMemoryObjectParameterivEXT:
	jmp *slot_glMemoryObjectParameterivEXT(%rip)
lazy_glMemoryObjectParameterivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMemoryObjectParameterivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMemoryObjectParameterivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMemoryObjectParameterivEXT, .-glMemoryObjectParameterivEXT
.p2align 4
.globl glMinSampleShading
.type glMinSampleShading, @function
glMinSampleShading:
	jmp *slot_glMinSampleShading(%rip)
lazy_glMinSampleShading:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMinSampleShading(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMinSampleShading(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMinSampleShading, .-glMinSampleShading
.p2align 4
.globl glMinSampleShadingOES
.type glMinSampleShadingOES, @function
glMinSampleShadingOES:
	jmp *slot_glMinSampleShadingOES(%rip)
lazy_glMinSampleShadingOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMinSampleShadingOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMinSampleShadingOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMinSampleShadingOES, .-glMinSampleShadingOES
.p2align 4
.globl glMultiDrawArraysEXT
.type glMultiDrawArraysEXT, @function
glMultiDrawArraysEXT:
	jmp *slot_glMultiDrawArraysEXT(%rip)
lazy_glMultiDrawArraysEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMultiDrawArraysEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMultiDrawArraysEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMultiDrawArraysEXT, .-glMultiDrawArraysEXT
.p2align 4
.globl glMultiDrawArraysIndirectEXT
.type glMultiDrawArraysIndirectEXT, @function
glMultiDrawArraysIndirectEXT:
	jmp *slot_glMultiDrawArraysIndirectEXT(%rip)
lazy_glMultiDrawArraysIndirectEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMultiDrawArraysIndirectEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMultiDrawArraysIndirectEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMultiDrawArraysIndirectEXT, .-glMultiDrawArraysIndirectEXT
.p2align 4
.globl glMultiDrawElementsBaseVertexEXT
.type glMultiDrawElementsBaseVertexEXT, @function
glMultiDrawElementsBaseVertexEXT:
	jmp *slot_glMultiDrawElementsBaseVertexEXT(%rip)
lazy_glMultiDrawElementsBaseVertexEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMultiDrawElementsBaseVertexEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMultiDrawElementsBaseVertexEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMultiDrawElementsBaseVertexEXT, .-glMultiDrawElementsBaseVertexEXT
.p2align 4
.globl glMultiDrawElementsEXT
.type glMultiDrawElementsEXT, @function
glMultiDrawElementsEXT:
	jmp *slot_glMultiDrawElementsEXT(%rip)
lazy_glMultiDrawElementsEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMultiDrawElementsEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMultiDrawElementsEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMultiDrawElementsEXT, .-glMultiDrawElementsEXT
.p2align 4
.globl glMultiDrawElementsIndirectEXT
.type glMultiDrawElementsIndirectEXT, @function
glMultiDrawElementsIndirectEXT:
	jmp *slot_glMultiDrawElementsIndirectEXT(%rip)
lazy_glMultiDrawElementsIndirectEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glMultiDrawElementsIndirectEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glMultiDrawElementsIndirectEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glMultiDrawElementsIndirectEXT, .-glMultiDrawElementsIndirectEXT
.p2align 4
.globl glNamedBufferStorageExternalEXT
.type glNamedBufferStorageExternalEXT, @function
glNamedBufferStorageExternalEXT:
	jmp *slot_glNamedBufferStorageExternalEXT(%rip)
lazy_glNamedBufferStorageExternalEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glNamedBufferStorageExternalEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glNamedBufferStorageExternalEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glNamedBufferStorageExternalEXT, .-glNamedBufferStorageExternalEXT
.p2align 4
.globl glNamedBufferStorageMemEXT
.type glNamedBufferStorageMemEXT, @function
glNamedBufferStorageMemEXT:
	jmp *slot_glNamedBufferStorageMemEXT(%rip)
lazy_glNamedBufferStorageMemEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glNamedBufferStorageMemEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glNamedBufferStorageMemEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glNamedBufferStorageMemEXT, .-glNamedBufferStorageMemEXT
.p2align 4
.globl glNamedFramebufferSampleLocationsfvNV
.type glNamedFramebufferSampleLocationsfvNV, @function
glNamedFramebufferSampleLocationsfvNV:
	jmp *slot_glNamedFramebufferSampleLocationsfvNV(%rip)
lazy_glNamedFramebufferSampleLocationsfvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glNamedFramebufferSampleLocationsfvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glNamedFramebufferSampleLocationsfvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glNamedFramebufferSampleLocationsfvNV, .-glNamedFramebufferSampleLocationsfvNV
.p2align 4
.globl glObjectLabel
.type glObjectLabel, @function
glObjectLabel:
	jmp *slot_glObjectLabel(%rip)
lazy_glObjectLabel:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glObjectLabel(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glObjectLabel(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glObjectLabel, .-glObjectLabel
.p2align 4
.globl glObjectLabelKHR
.type glObjectLabelKHR, @function
glObjectLabelKHR:
	jmp *slot_glObjectLabelKHR(%rip)
lazy_glObjectLabelKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glObjectLabelKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glObjectLabelKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glObjectLabelKHR, .-glObjectLabelKHR
.p2align 4
.globl glObjectPtrLabel
.type glObjectPtrLabel, @function
glObjectPtrLabel:
	jmp *slot_glObjectPtrLabel(%rip)
lazy_glObjectPtrLabel:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glObjectPtrLabel(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glObjectPtrLabel(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glObjectPtrLabel, .-glObjectPtrLabel
.p2align 4
.globl glObjectPtrLabelKHR
.type glObjectPtrLabelKHR, @function
glObjectPtrLabelKHR:
	jmp *slot_glObjectPtrLabelKHR(%rip)
lazy_glObjectPtrLabelKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glObjectPtrLabelKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glObjectPtrLabelKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glObjectPtrLabelKHR, .-glObjectPtrLabelKHR
.p2align 4
.globl glPatchParameteri
.type glPatchParameteri, @function
glPatchParameteri:
	jmp *slot_glPatchParameteri(%rip)
lazy_glPatchParameteri:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPatchParameteri(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPatchParameteri(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPatchParameteri, .-glPatchParameteri
.p2align 4
.globl glPatchParameteriEXT
.type glPatchParameteriEXT, @function
glPatchParameteriEXT:
	jmp *slot_glPatchParameteriEXT(%rip)
lazy_glPatchParameteriEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPatchParameteriEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPatchParameteriEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPatchParameteriEXT, .-glPatchParameteriEXT
.p2align 4
.globl glPatchParameteriOES
.type glPatchParameteriOES, @function
glPatchParameteriOES:
	jmp *slot_glPatchParameteriOES(%rip)
lazy_glPatchParameteriOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPatchParameteriOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPatchParameteriOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPatchParameteriOES, .-glPatchParameteriOES
.p2align 4
.globl glPathCommandsNV
.type glPathCommandsNV, @function
glPathCommandsNV:
	jmp *slot_glPathCommandsNV(%rip)
lazy_glPathCommandsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathCommandsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathCommandsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathCommandsNV, .-glPathCommandsNV
.p2align 4
.globl glPathCoordsNV
.type glPathCoordsNV, @function
glPathCoordsNV:
	jmp *slot_glPathCoordsNV(%rip)
lazy_glPathCoordsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathCoordsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathCoordsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathCoordsNV, .-glPathCoordsNV
.p2align 4
.globl glPathCoverDepthFuncNV
.type glPathCoverDepthFuncNV, @function
glPathCoverDepthFuncNV:
	jmp *slot_glPathCoverDepthFuncNV(%rip)
lazy_glPathCoverDepthFuncNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathCoverDepthFuncNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathCoverDepthFuncNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathCoverDepthFuncNV, .-glPathCoverDepthFuncNV
.p2align 4
.globl glPathDashArrayNV
.type glPathDashArrayNV, @function
glPathDashArrayNV:
	jmp *slot_glPathDashArrayNV(%rip)
lazy_glPathDashArrayNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathDashArrayNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathDashArrayNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathDashArrayNV, .-glPathDashArrayNV
.p2align 4
.globl glPathGlyphIndexArrayNV
.type glPathGlyphIndexArrayNV, @function
glPathGlyphIndexArrayNV:
	jmp *slot_glPathGlyphIndexArrayNV(%rip)
lazy_glPathGlyphIndexArrayNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathGlyphIndexArrayNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathGlyphIndexArrayNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathGlyphIndexArrayNV, .-glPathGlyphIndexArrayNV
.p2align 4
.globl glPathGlyphIndexRangeNV
.type glPathGlyphIndexRangeNV, @function
glPathGlyphIndexRangeNV:
	jmp *slot_glPathGlyphIndexRangeNV(%rip)
lazy_glPathGlyphIndexRangeNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathGlyphIndexRangeNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathGlyphIndexRangeNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathGlyphIndexRangeNV, .-glPathGlyphIndexRangeNV
.p2align 4
.globl glPathGlyphRangeNV
.type glPathGlyphRangeNV, @function
glPathGlyphRangeNV:
	jmp *slot_glPathGlyphRangeNV(%rip)
lazy_glPathGlyphRangeNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathGlyphRangeNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathGlyphRangeNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathGlyphRangeNV, .-glPathGlyphRangeNV
.p2align 4
.globl glPathGlyphsNV
.type glPathGlyphsNV, @function
glPathGlyphsNV:
	jmp *slot_glPathGlyphsNV(%rip)
lazy_glPathGlyphsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathGlyphsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathGlyphsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathGlyphsNV, .-glPathGlyphsNV
.p2align 4
.globl glPathMemoryGlyphIndexArrayNV
.type glPathMemoryGlyphIndexArrayNV, @function
glPathMemoryGlyphIndexArrayNV:
	jmp *slot_glPathMemoryGlyphIndexArrayNV(%rip)
lazy_glPathMemoryGlyphIndexArrayNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathMemoryGlyphIndexArrayNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathMemoryGlyphIndexArrayNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathMemoryGlyphIndexArrayNV, .-glPathMemoryGlyphIndexArrayNV
.p2align 4
.globl glPathParameterfNV
.type glPathParameterfNV, @function
glPathParameterfNV:
	jmp *slot_glPathParameterfNV(%rip)
lazy_glPathParameterfNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathParameterfNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathParameterfNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathParameterfNV, .-glPathParameterfNV
.p2align 4
.globl glPathParameterfvNV
.type glPathParameterfvNV, @function
glPathParameterfvNV:
	jmp *slot_glPathParameterfvNV(%rip)
lazy_glPathParameterfvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathParameterfvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathParameterfvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathParameterfvNV, .-glPathParameterfvNV
.p2align 4
.globl glPathParameteriNV
.type glPathParameteriNV, @function
glPathParameteriNV:
	jmp *slot_glPathParameteriNV(%rip)
lazy_glPathParameteriNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathParameteriNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathParameteriNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathParameteriNV, .-glPathParameteriNV
.p2align 4
.globl glPathParameterivNV
.type glPathParameterivNV, @function
glPathParameterivNV:
	jmp *slot_glPathParameterivNV(%rip)
lazy_glPathParameterivNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathParameterivNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathParameterivNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathParameterivNV, .-glPathParameterivNV
.p2align 4
.globl glPathStencilDepthOffsetNV
.type glPathStencilDepthOffsetNV, @function
glPathStencilDepthOffsetNV:
	jmp *slot_glPathStencilDepthOffsetNV(%rip)
lazy_glPathStencilDepthOffsetNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathStencilDepthOffsetNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathStencilDepthOffsetNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathStencilDepthOffsetNV, .-glPathStencilDepthOffsetNV
.p2align 4
.globl glPathStencilFuncNV
.type glPathStencilFuncNV, @function
glPathStencilFuncNV:
	jmp *slot_glPathStencilFuncNV(%rip)
lazy_glPathStencilFuncNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathStencilFuncNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathStencilFuncNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathStencilFuncNV, .-glPathStencilFuncNV
.p2align 4
.globl glPathStringNV
.type glPathStringNV, @function
glPathStringNV:
	jmp *slot_glPathStringNV(%rip)
lazy_glPathStringNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathStringNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathStringNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathStringNV, .-glPathStringNV
.p2align 4
.globl glPathSubCommandsNV
.type glPathSubCommandsNV, @function
glPathSubCommandsNV:
	jmp *slot_glPathSubCommandsNV(%rip)
lazy_glPathSubCommandsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathSubCommandsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathSubCommandsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathSubCommandsNV, .-glPathSubCommandsNV
.p2align 4
.globl glPathSubCoordsNV
.type glPathSubCoordsNV, @function
glPathSubCoordsNV:
	jmp *slot_glPathSubCoordsNV(%rip)
lazy_glPathSubCoordsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPathSubCoordsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPathSubCoordsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPathSubCoordsNV, .-glPathSubCoordsNV
.p2align 4
.globl glPointAlongPathNV
.type glPointAlongPathNV, @function
glPointAlongPathNV:
	jmp *slot_glPointAlongPathNV(%rip)
lazy_glPointAlongPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPointAlongPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPointAlongPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPointAlongPathNV, .-glPointAlongPathNV
.p2align 4
.globl glPolygonModeNV
.type glPolygonModeNV, @function
glPolygonModeNV:
	jmp *slot_glPolygonModeNV(%rip)
lazy_glPolygonModeNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPolygonModeNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPolygonModeNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPolygonModeNV, .-glPolygonModeNV
.p2align 4
.globl glPolygonOffsetClampEXT
.type glPolygonOffsetClampEXT, @function
glPolygonOffsetClampEXT:
	jmp *slot_glPolygonOffsetClampEXT(%rip)
lazy_glPolygonOffsetClampEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPolygonOffsetClampEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPolygonOffsetClampEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPolygonOffsetClampEXT, .-glPolygonOffsetClampEXT
.p2align 4
.globl glPopDebugGroup
.type glPopDebugGroup, @function
glPopDebugGroup:
	jmp *slot_glPopDebugGroup(%rip)
lazy_glPopDebugGroup:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPopDebugGroup(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPopDebugGroup(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPopDebugGroup, .-glPopDebugGroup
.p2align 4
.globl glPopDebugGroupKHR
.type glPopDebugGroupKHR, @function
glPopDebugGroupKHR:
	jmp *slot_glPopDebugGroupKHR(%rip)
lazy_glPopDebugGroupKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPopDebugGroupKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPopDebugGroupKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPopDebugGroupKHR, .-glPopDebugGroupKHR
.p2align 4
.globl glPopGroupMarkerEXT
.type glPopGroupMarkerEXT, @function
glPopGroupMarkerEXT:
	jmp *slot_glPopGroupMarkerEXT(%rip)
lazy_glPopGroupMarkerEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPopGroupMarkerEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPopGroupMarkerEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPopGroupMarkerEXT, .-glPopGroupMarkerEXT
.p2align 4
.globl glPrimitiveBoundingBox
.type glPrimitiveBoundingBox, @function
glPrimitiveBoundingBox:
	jmp *slot_glPrimitiveBoundingBox(%rip)
lazy_glPrimitiveBoundingBox:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPrimitiveBoundingBox(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPrimitiveBoundingBox(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPrimitiveBoundingBox, .-glPrimitiveBoundingBox
.p2align 4
.globl glPrimitiveBoundingBoxEXT
.type glPrimitiveBoundingBoxEXT, @function
glPrimitiveBoundingBoxEXT:
	jmp *slot_glPrimitiveBoundingBoxEXT(%rip)
lazy_glPrimitiveBoundingBoxEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPrimitiveBoundingBoxEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPrimitiveBoundingBoxEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPrimitiveBoundingBoxEXT, .-glPrimitiveBoundingBoxEXT
.p2align 4
.globl glPrimitiveBoundingBoxOES
.type glPrimitiveBoundingBoxOES, @function
glPrimitiveBoundingBoxOES:
	jmp *slot_glPrimitiveBoundingBoxOES(%rip)
lazy_glPrimitiveBoundingBoxOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPrimitiveBoundingBoxOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPrimitiveBoundingBoxOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPrimitiveBoundingBoxOES, .-glPrimitiveBoundingBoxOES
.p2align 4
.globl glProgramBinaryOES
.type glProgramBinaryOES, @function
glProgramBinaryOES:
	jmp *slot_glProgramBinaryOES(%rip)
lazy_glProgramBinaryOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramBinaryOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramBinaryOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramBinaryOES, .-glProgramBinaryOES
.p2align 4
.globl glProgramParameteriEXT
.type glProgramParameteriEXT, @function
glProgramParameteriEXT:
	jmp *slot_glProgramParameteriEXT(%rip)
lazy_glProgramParameteriEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramParameteriEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramParameteriEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramParameteriEXT, .-glProgramParameteriEXT
.p2align 4
.globl glProgramPathFragmentInputGenNV
.type glProgramPathFragmentInputGenNV, @function
glProgramPathFragmentInputGenNV:
	jmp *slot_glProgramPathFragmentInputGenNV(%rip)
lazy_glProgramPathFragmentInputGenNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramPathFragmentInputGenNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramPathFragmentInputGenNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramPathFragmentInputGenNV, .-glProgramPathFragmentInputGenNV
.p2align 4
.globl glProgramUniform1f
.type glProgramUniform1f, @function
glProgramUniform1f:
	jmp *slot_glProgramUniform1f(%rip)
lazy_glProgramUniform1f:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1f(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1f(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1f, .-glProgramUniform1f
.p2align 4
.globl glProgramUniform1fEXT
.type glProgramUniform1fEXT, @function
glProgramUniform1fEXT:
	jmp *slot_glProgramUniform1fEXT(%rip)
lazy_glProgramUniform1fEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1fEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1fEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1fEXT, .-glProgramUniform1fEXT
.p2align 4
.globl glProgramUniform1fv
.type glProgramUniform1fv, @function
glProgramUniform1fv:
	jmp *slot_glProgramUniform1fv(%rip)
lazy_glProgramUniform1fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1fv, .-glProgramUniform1fv
.p2align 4
.globl glProgramUniform1fvEXT
.type glProgramUniform1fvEXT, @function
glProgramUniform1fvEXT:
	jmp *slot_glProgramUniform1fvEXT(%rip)
lazy_glProgramUniform1fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1fvEXT, .-glProgramUniform1fvEXT
.p2align 4
.globl glProgramUniform1i
.type glProgramUniform1i, @function
glProgramUniform1i:
	jmp *slot_glProgramUniform1i(%rip)
lazy_glProgramUniform1i:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1i(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1i(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1i, .-glProgramUniform1i
.p2align 4
.globl glProgramUniform1i64NV
.type glProgramUniform1i64NV, @function
glProgramUniform1i64NV:
	jmp *slot_glProgramUniform1i64NV(%rip)
lazy_glProgramUniform1i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1i64NV, .-glProgramUniform1i64NV
.p2align 4
.globl glProgramUniform1i64vNV
.type glProgramUniform1i64vNV, @function
glProgramUniform1i64vNV:
	jmp *slot_glProgramUniform1i64vNV(%rip)
lazy_glProgramUniform1i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1i64vNV, .-glProgramUniform1i64vNV
.p2align 4
.globl glProgramUniform1iEXT
.type glProgramUniform1iEXT, @function
glProgramUniform1iEXT:
	jmp *slot_glProgramUniform1iEXT(%rip)
lazy_glProgramUniform1iEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1iEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1iEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1iEXT, .-glProgramUniform1iEXT
.p2align 4
.globl glProgramUniform1iv
.type glProgramUniform1iv, @function
glProgramUniform1iv:
	jmp *slot_glProgramUniform1iv(%rip)
lazy_glProgramUniform1iv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1iv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1iv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1iv, .-glProgramUniform1iv
.p2align 4
.globl glProgramUniform1ivEXT
.type glProgramUniform1ivEXT, @function
glProgramUniform1ivEXT:
	jmp *slot_glProgramUniform1ivEXT(%rip)
lazy_glProgramUniform1ivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1ivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1ivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1ivEXT, .-glProgramUniform1ivEXT
.p2align 4
.globl glProgramUniform1ui
.type glProgramUniform1ui, @function
glProgramUniform1ui:
	jmp *slot_glProgramUniform1ui(%rip)
lazy_glProgramUniform1ui:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1ui(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1ui(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1ui, .-glProgramUniform1ui
.p2align 4
.globl glProgramUniform1ui64NV
.type glProgramUniform1ui64NV, @function
glProgramUniform1ui64NV:
	jmp *slot_glProgramUniform1ui64NV(%rip)
lazy_glProgramUniform1ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1ui64NV, .-glProgramUniform1ui64NV
.p2align 4
.globl glProgramUniform1ui64vNV
.type glProgramUniform1ui64vNV, @function
glProgramUniform1ui64vNV:
	jmp *slot_glProgramUniform1ui64vNV(%rip)
lazy_glProgramUniform1ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1ui64vNV, .-glProgramUniform1ui64vNV
.p2align 4
.globl glProgramUniform1uiEXT
.type glProgramUniform1uiEXT, @function
glProgramUniform1uiEXT:
	jmp *slot_glProgramUniform1uiEXT(%rip)
lazy_glProgramUniform1uiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1uiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1uiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1uiEXT, .-glProgramUniform1uiEXT
.p2align 4
.globl glProgramUniform1uiv
.type glProgramUniform1uiv, @function
glProgramUniform1uiv:
	jmp *slot_glProgramUniform1uiv(%rip)
lazy_glProgramUniform1uiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1uiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1uiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1uiv, .-glProgramUniform1uiv
.p2align 4
.globl glProgramUniform1uivEXT
.type glProgramUniform1uivEXT, @function
glProgramUniform1uivEXT:
	jmp *slot_glProgramUniform1uivEXT(%rip)
lazy_glProgramUniform1uivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform1uivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform1uivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform1uivEXT, .-glProgramUniform1uivEXT
.p2align 4
.globl glProgramUniform2f
.type glProgramUniform2f, @function
glProgramUniform2f:
	jmp *slot_glProgramUniform2f(%rip)
lazy_glProgramUniform2f:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2f(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2f(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2f, .-glProgramUniform2f
.p2align 4
.globl glProgramUniform2fEXT
.type glProgramUniform2fEXT, @function
glProgramUniform2fEXT:
	jmp *slot_glProgramUniform2fEXT(%rip)
lazy_glProgramUniform2fEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2fEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2fEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2fEXT, .-glProgramUniform2fEXT
.p2align 4
.globl glProgramUniform2fv
.type glProgramUniform2fv, @function
glProgramUniform2fv:
	jmp *slot_glProgramUniform2fv(%rip)
lazy_glProgramUniform2fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2fv, .-glProgramUniform2fv
.p2align 4
.globl glProgramUniform2fvEXT
.type glProgramUniform2fvEXT, @function
glProgramUniform2fvEXT:
	jmp *slot_glProgramUniform2fvEXT(%rip)
lazy_glProgramUniform2fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2fvEXT, .-glProgramUniform2fvEXT
.p2align 4
.globl glProgramUniform2i
.type glProgramUniform2i, @function
glProgramUniform2i:
	jmp *slot_glProgramUniform2i(%rip)
lazy_glProgramUniform2i:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2i(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2i(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2i, .-glProgramUniform2i
.p2align 4
.globl glProgramUniform2i64NV
.type glProgramUniform2i64NV, @function
glProgramUniform2i64NV:
	jmp *slot_glProgramUniform2i64NV(%rip)
lazy_glProgramUniform2i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2i64NV, .-glProgramUniform2i64NV
.p2align 4
.globl glProgramUniform2i64vNV
.type glProgramUniform2i64vNV, @function
glProgramUniform2i64vNV:
	jmp *slot_glProgramUniform2i64vNV(%rip)
lazy_glProgramUniform2i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2i64vNV, .-glProgramUniform2i64vNV
.p2align 4
.globl glProgramUniform2iEXT
.type glProgramUniform2iEXT, @function
glProgramUniform2iEXT:
	jmp *slot_glProgramUniform2iEXT(%rip)
lazy_glProgramUniform2iEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2iEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2iEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2iEXT, .-glProgramUniform2iEXT
.p2align 4
.globl glProgramUniform2iv
.type glProgramUniform2iv, @function
glProgramUniform2iv:
	jmp *slot_glProgramUniform2iv(%rip)
lazy_glProgramUniform2iv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2iv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2iv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2iv, .-glProgramUniform2iv
.p2align 4
.globl glProgramUniform2ivEXT
.type glProgramUniform2ivEXT, @function
glProgramUniform2ivEXT:
	jmp *slot_glProgramUniform2ivEXT(%rip)
lazy_glProgramUniform2ivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2ivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2ivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2ivEXT, .-glProgramUniform2ivEXT
.p2align 4
.globl glProgramUniform2ui
.type glProgramUniform2ui, @function
glProgramUniform2ui:
	jmp *slot_glProgramUniform2ui(%rip)
lazy_glProgramUniform2ui:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2ui(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2ui(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2ui, .-glProgramUniform2ui
.p2align 4
.globl glProgramUniform2ui64NV
.type glProgramUniform2ui64NV, @function
glProgramUniform2ui64NV:
	jmp *slot_glProgramUniform2ui64NV(%rip)
lazy_glProgramUniform2ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2ui64NV, .-glProgramUniform2ui64NV
.p2align 4
.globl glProgramUniform2ui64vNV
.type glProgramUniform2ui64vNV, @function
glProgramUniform2ui64vNV:
	jmp *slot_glProgramUniform2ui64vNV(%rip)
lazy_glProgramUniform2ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2ui64vNV, .-glProgramUniform2ui64vNV
.p2align 4
.globl glProgramUniform2uiEXT
.type glProgramUniform2uiEXT, @function
glProgramUniform2uiEXT:
	jmp *slot_glProgramUniform2uiEXT(%rip)
lazy_glProgramUniform2uiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2uiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2uiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2uiEXT, .-glProgramUniform2uiEXT
.p2align 4
.globl glProgramUniform2uiv
.type glProgramUniform2uiv, @function
glProgramUniform2uiv:
	jmp *slot_glProgramUniform2uiv(%rip)
lazy_glProgramUniform2uiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2uiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2uiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2uiv, .-glProgramUniform2uiv
.p2align 4
.globl glProgramUniform2uivEXT
.type glProgramUniform2uivEXT, @function
glProgramUniform2uivEXT:
	jmp *slot_glProgramUniform2uivEXT(%rip)
lazy_glProgramUniform2uivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform2uivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform2uivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform2uivEXT, .-glProgramUniform2uivEXT
.p2align 4
.globl glProgramUniform3f
.type glProgramUniform3f, @function
glProgramUniform3f:
	jmp *slot_glProgramUniform3f(%rip)
lazy_glProgramUniform3f:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3f(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3f(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3f, .-glProgramUniform3f
.p2align 4
.globl glProgramUniform3fEXT
.type glProgramUniform3fEXT, @function
glProgramUniform3fEXT:
	jmp *slot_glProgramUniform3fEXT(%rip)
lazy_glProgramUniform3fEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3fEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3fEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3fEXT, .-glProgramUniform3fEXT
.p2align 4
.globl glProgramUniform3fv
.type glProgramUniform3fv, @function
glProgramUniform3fv:
	jmp *slot_glProgramUniform3fv(%rip)
lazy_glProgramUniform3fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3fv, .-glProgramUniform3fv
.p2align 4
.globl glProgramUniform3fvEXT
.type glProgramUniform3fvEXT, @function
glProgramUniform3fvEXT:
	jmp *slot_glProgramUniform3fvEXT(%rip)
lazy_glProgramUniform3fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3fvEXT, .-glProgramUniform3fvEXT
.p2align 4
.globl glProgramUniform3i
.type glProgramUniform3i, @function
glProgramUniform3i:
	jmp *slot_glProgramUniform3i(%rip)
lazy_glProgramUniform3i:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3i(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3i(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3i, .-glProgramUniform3i
.p2align 4
.globl glProgramUniform3i64NV
.type glProgramUniform3i64NV, @function
glProgramUniform3i64NV:
	jmp *slot_glProgramUniform3i64NV(%rip)
lazy_glProgramUniform3i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3i64NV, .-glProgramUniform3i64NV
.p2align 4
.globl glProgramUniform3i64vNV
.type glProgramUniform3i64vNV, @function
glProgramUniform3i64vNV:
	jmp *slot_glProgramUniform3i64vNV(%rip)
lazy_glProgramUniform3i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3i64vNV, .-glProgramUniform3i64vNV
.p2align 4
.globl glProgramUniform3iEXT
.type glProgramUniform3iEXT, @function
glProgramUniform3iEXT:
	jmp *slot_glProgramUniform3iEXT(%rip)
lazy_glProgramUniform3iEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3iEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3iEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3iEXT, .-glProgramUniform3iEXT
.p2align 4
.globl glProgramUniform3iv
.type glProgramUniform3iv, @function
glProgramUniform3iv:
	jmp *slot_glProgramUniform3iv(%rip)
lazy_glProgramUniform3iv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3iv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3iv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3iv, .-glProgramUniform3iv
.p2align 4
.globl glProgramUniform3ivEXT
.type glProgramUniform3ivEXT, @function
glProgramUniform3ivEXT:
	jmp *slot_glProgramUniform3ivEXT(%rip)
lazy_glProgramUniform3ivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3ivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3ivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3ivEXT, .-glProgramUniform3ivEXT
.p2align 4
.globl glProgramUniform3ui
.type glProgramUniform3ui, @function
glProgramUniform3ui:
	jmp *slot_glProgramUniform3ui(%rip)
lazy_glProgramUniform3ui:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3ui(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3ui(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3ui, .-glProgramUniform3ui
.p2align 4
.globl glProgramUniform3ui64NV
.type glProgramUniform3ui64NV, @function
glProgramUniform3ui64NV:
	jmp *slot_glProgramUniform3ui64NV(%rip)
lazy_glProgramUniform3ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3ui64NV, .-glProgramUniform3ui64NV
.p2align 4
.globl glProgramUniform3ui64vNV
.type glProgramUniform3ui64vNV, @function
glProgramUniform3ui64vNV:
	jmp *slot_glProgramUniform3ui64vNV(%rip)
lazy_glProgramUniform3ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3ui64vNV, .-glProgramUniform3ui64vNV
.p2align 4
.globl glProgramUniform3uiEXT
.type glProgramUniform3uiEXT, @function
glProgramUniform3uiEXT:
	jmp *slot_glProgramUniform3uiEXT(%rip)
lazy_glProgramUniform3uiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3uiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3uiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3uiEXT, .-glProgramUniform3uiEXT
.p2align 4
.globl glProgramUniform3uiv
.type glProgramUniform3uiv, @function
glProgramUniform3uiv:
	jmp *slot_glProgramUniform3uiv(%rip)
lazy_glProgramUniform3uiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3uiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3uiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3uiv, .-glProgramUniform3uiv
.p2align 4
.globl glProgramUniform3uivEXT
.type glProgramUniform3uivEXT, @function
glProgramUniform3uivEXT:
	jmp *slot_glProgramUniform3uivEXT(%rip)
lazy_glProgramUniform3uivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform3uivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform3uivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform3uivEXT, .-glProgramUniform3uivEXT
.p2align 4
.globl glProgramUniform4f
.type glProgramUniform4f, @function
glProgramUniform4f:
	jmp *slot_glProgramUniform4f(%rip)
lazy_glProgramUniform4f:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4f(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4f(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4f, .-glProgramUniform4f
.p2align 4
.globl glProgramUniform4fEXT
.type glProgramUniform4fEXT, @function
glProgramUniform4fEXT:
	jmp *slot_glProgramUniform4fEXT(%rip)
lazy_glProgramUniform4fEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4fEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4fEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4fEXT, .-glProgramUniform4fEXT
.p2align 4
.globl glProgramUniform4fv
.type glProgramUniform4fv, @function
glProgramUniform4fv:
	jmp *slot_glProgramUniform4fv(%rip)
lazy_glProgramUniform4fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4fv, .-glProgramUniform4fv
.p2align 4
.globl glProgramUniform4fvEXT
.type glProgramUniform4fvEXT, @function
glProgramUniform4fvEXT:
	jmp *slot_glProgramUniform4fvEXT(%rip)
lazy_glProgramUniform4fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4fvEXT, .-glProgramUniform4fvEXT
.p2align 4
.globl glProgramUniform4i
.type glProgramUniform4i, @function
glProgramUniform4i:
	jmp *slot_glProgramUniform4i(%rip)
lazy_glProgramUniform4i:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4i(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4i(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4i, .-glProgramUniform4i
.p2align 4
.globl glProgramUniform4i64NV
.type glProgramUniform4i64NV, @function
glProgramUniform4i64NV:
	jmp *slot_glProgramUniform4i64NV(%rip)
lazy_glProgramUniform4i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4i64NV, .-glProgramUniform4i64NV
.p2align 4
.globl glProgramUniform4i64vNV
.type glProgramUniform4i64vNV, @function
glProgramUniform4i64vNV:
	jmp *slot_glProgramUniform4i64vNV(%rip)
lazy_glProgramUniform4i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4i64vNV, .-glProgramUniform4i64vNV
.p2align 4
.globl glProgramUniform4iEXT
.type glProgramUniform4iEXT, @function
glProgramUniform4iEXT:
	jmp *slot_glProgramUniform4iEXT(%rip)
lazy_glProgramUniform4iEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4iEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4iEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4iEXT, .-glProgramUniform4iEXT
.p2align 4
.globl glProgramUniform4iv
.type glProgramUniform4iv, @function
glProgramUniform4iv:
	jmp *slot_glProgramUniform4iv(%rip)
lazy_glProgramUniform4iv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4iv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4iv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4iv, .-glProgramUniform4iv
.p2align 4
.globl glProgramUniform4ivEXT
.type glProgramUniform4ivEXT, @function
glProgramUniform4ivEXT:
	jmp *slot_glProgramUniform4ivEXT(%rip)
lazy_glProgramUniform4ivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4ivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4ivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4ivEXT, .-glProgramUniform4ivEXT
.p2align 4
.globl glProgramUniform4ui
.type glProgramUniform4ui, @function
glProgramUniform4ui:
	jmp *slot_glProgramUniform4ui(%rip)
lazy_glProgramUniform4ui:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4ui(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4ui(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4ui, .-glProgramUniform4ui
.p2align 4
.globl glProgramUniform4ui64NV
.type glProgramUniform4ui64NV, @function
glProgramUniform4ui64NV:
	jmp *slot_glProgramUniform4ui64NV(%rip)
lazy_glProgramUniform4ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4ui64NV, .-glProgramUniform4ui64NV
.p2align 4
.globl glProgramUniform4ui64vNV
.type glProgramUniform4ui64vNV, @function
glProgramUniform4ui64vNV:
	jmp *slot_glProgramUniform4ui64vNV(%rip)
lazy_glProgramUniform4ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4ui64vNV, .-glProgramUniform4ui64vNV
.p2align 4
.globl glProgramUniform4uiEXT
.type glProgramUniform4uiEXT, @function
glProgramUniform4uiEXT:
	jmp *slot_glProgramUniform4uiEXT(%rip)
lazy_glProgramUniform4uiEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4uiEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4uiEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4uiEXT, .-glProgramUniform4uiEXT
.p2align 4
.globl glProgramUniform4uiv
.type glProgramUniform4uiv, @function
glProgramUniform4uiv:
	jmp *slot_glProgramUniform4uiv(%rip)
lazy_glProgramUniform4uiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4uiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4uiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4uiv, .-glProgramUniform4uiv
.p2align 4
.globl glProgramUniform4uivEXT
.type glProgramUniform4uivEXT, @function
glProgramUniform4uivEXT:
	jmp *slot_glProgramUniform4uivEXT(%rip)
lazy_glProgramUniform4uivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniform4uivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniform4uivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniform4uivEXT, .-glProgramUniform4uivEXT
.p2align 4
.globl glProgramUniformHandleui64IMG
.type glProgramUniformHandleui64IMG, @function
glProgramUniformHandleui64IMG:
	jmp *slot_glProgramUniformHandleui64IMG(%rip)
lazy_glProgramUniformHandleui64IMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformHandleui64IMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformHandleui64IMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformHandleui64IMG, .-glProgramUniformHandleui64IMG
.p2align 4
.globl glProgramUniformHandleui64NV
.type glProgramUniformHandleui64NV, @function
glProgramUniformHandleui64NV:
	jmp *slot_glProgramUniformHandleui64NV(%rip)
lazy_glProgramUniformHandleui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformHandleui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformHandleui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformHandleui64NV, .-glProgramUniformHandleui64NV
.p2align 4
.globl glProgramUniformHandleui64vIMG
.type glProgramUniformHandleui64vIMG, @function
glProgramUniformHandleui64vIMG:
	jmp *slot_glProgramUniformHandleui64vIMG(%rip)
lazy_glProgramUniformHandleui64vIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformHandleui64vIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformHandleui64vIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformHandleui64vIMG, .-glProgramUniformHandleui64vIMG
.p2align 4
.globl glProgramUniformHandleui64vNV
.type glProgramUniformHandleui64vNV, @function
glProgramUniformHandleui64vNV:
	jmp *slot_glProgramUniformHandleui64vNV(%rip)
lazy_glProgramUniformHandleui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformHandleui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformHandleui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformHandleui64vNV, .-glProgramUniformHandleui64vNV
.p2align 4
.globl glProgramUniformMatrix2fv
.type glProgramUniformMatrix2fv, @function
glProgramUniformMatrix2fv:
	jmp *slot_glProgramUniformMatrix2fv(%rip)
lazy_glProgramUniformMatrix2fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix2fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix2fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix2fv, .-glProgramUniformMatrix2fv
.p2align 4
.globl glProgramUniformMatrix2fvEXT
.type glProgramUniformMatrix2fvEXT, @function
glProgramUniformMatrix2fvEXT:
	jmp *slot_glProgramUniformMatrix2fvEXT(%rip)
lazy_glProgramUniformMatrix2fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix2fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix2fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix2fvEXT, .-glProgramUniformMatrix2fvEXT
.p2align 4
.globl glProgramUniformMatrix2x3fv
.type glProgramUniformMatrix2x3fv, @function
glProgramUniformMatrix2x3fv:
	jmp *slot_glProgramUniformMatrix2x3fv(%rip)
lazy_glProgramUniformMatrix2x3fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix2x3fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix2x3fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix2x3fv, .-glProgramUniformMatrix2x3fv
.p2align 4
.globl glProgramUniformMatrix2x3fvEXT
.type glProgramUniformMatrix2x3fvEXT, @function
glProgramUniformMatrix2x3fvEXT:
	jmp *slot_glProgramUniformMatrix2x3fvEXT(%rip)
lazy_glProgramUniformMatrix2x3fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix2x3fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix2x3fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix2x3fvEXT, .-glProgramUniformMatrix2x3fvEXT
.p2align 4
.globl glProgramUniformMatrix2x4fv
.type glProgramUniformMatrix2x4fv, @function
glProgramUniformMatrix2x4fv:
	jmp *slot_glProgramUniformMatrix2x4fv(%rip)
lazy_glProgramUniformMatrix2x4fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix2x4fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix2x4fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix2x4fv, .-glProgramUniformMatrix2x4fv
.p2align 4
.globl glProgramUniformMatrix2x4fvEXT
.type glProgramUniformMatrix2x4fvEXT, @function
glProgramUniformMatrix2x4fvEXT:
	jmp *slot_glProgramUniformMatrix2x4fvEXT(%rip)
lazy_glProgramUniformMatrix2x4fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix2x4fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix2x4fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix2x4fvEXT, .-glProgramUniformMatrix2x4fvEXT
.p2align 4
.globl glProgramUniformMatrix3fv
.type glProgramUniformMatrix3fv, @function
glProgramUniformMatrix3fv:
	jmp *slot_glProgramUniformMatrix3fv(%rip)
lazy_glProgramUniformMatrix3fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix3fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix3fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix3fv, .-glProgramUniformMatrix3fv
.p2align 4
.globl glProgramUniformMatrix3fvEXT
.type glProgramUniformMatrix3fvEXT, @function
glProgramUniformMatrix3fvEXT:
	jmp *slot_glProgramUniformMatrix3fvEXT(%rip)
lazy_glProgramUniformMatrix3fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix3fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix3fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix3fvEXT, .-glProgramUniformMatrix3fvEXT
.p2align 4
.globl glProgramUniformMatrix3x2fv
.type glProgramUniformMatrix3x2fv, @function
glProgramUniformMatrix3x2fv:
	jmp *slot_glProgramUniformMatrix3x2fv(%rip)
lazy_glProgramUniformMatrix3x2fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix3x2fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix3x2fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix3x2fv, .-glProgramUniformMatrix3x2fv
.p2align 4
.globl glProgramUniformMatrix3x2fvEXT
.type glProgramUniformMatrix3x2fvEXT, @function
glProgramUniformMatrix3x2fvEXT:
	jmp *slot_glProgramUniformMatrix3x2fvEXT(%rip)
lazy_glProgramUniformMatrix3x2fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix3x2fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix3x2fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix3x2fvEXT, .-glProgramUniformMatrix3x2fvEXT
.p2align 4
.globl glProgramUniformMatrix3x4fv
.type glProgramUniformMatrix3x4fv, @function
glProgramUniformMatrix3x4fv:
	jmp *slot_glProgramUniformMatrix3x4fv(%rip)
lazy_glProgramUniformMatrix3x4fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix3x4fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix3x4fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix3x4fv, .-glProgramUniformMatrix3x4fv
.p2align 4
.globl glProgramUniformMatrix3x4fvEXT
.type glProgramUniformMatrix3x4fvEXT, @function
glProgramUniformMatrix3x4fvEXT:
	jmp *slot_glProgramUniformMatrix3x4fvEXT(%rip)
lazy_glProgramUniformMatrix3x4fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix3x4fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix3x4fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix3x4fvEXT, .-glProgramUniformMatrix3x4fvEXT
.p2align 4
.globl glProgramUniformMatrix4fv
.type glProgramUniformMatrix4fv, @function
glProgramUniformMatrix4fv:
	jmp *slot_glProgramUniformMatrix4fv(%rip)
lazy_glProgramUniformMatrix4fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix4fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix4fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix4fv, .-glProgramUniformMatrix4fv
.p2align 4
.globl glProgramUniformMatrix4fvEXT
.type glProgramUniformMatrix4fvEXT, @function
glProgramUniformMatrix4fvEXT:
	jmp *slot_glProgramUniformMatrix4fvEXT(%rip)
lazy_glProgramUniformMatrix4fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix4fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix4fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix4fvEXT, .-glProgramUniformMatrix4fvEXT
.p2align 4
.globl glProgramUniformMatrix4x2fv
.type glProgramUniformMatrix4x2fv, @function
glProgramUniformMatrix4x2fv:
	jmp *slot_glProgramUniformMatrix4x2fv(%rip)
lazy_glProgramUniformMatrix4x2fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix4x2fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix4x2fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix4x2fv, .-glProgramUniformMatrix4x2fv
.p2align 4
.globl glProgramUniformMatrix4x2fvEXT
.type glProgramUniformMatrix4x2fvEXT, @function
glProgramUniformMatrix4x2fvEXT:
	jmp *slot_glProgramUniformMatrix4x2fvEXT(%rip)
lazy_glProgramUniformMatrix4x2fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix4x2fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix4x2fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix4x2fvEXT, .-glProgramUniformMatrix4x2fvEXT
.p2align 4
.globl glProgramUniformMatrix4x3fv
.type glProgramUniformMatrix4x3fv, @function
glProgramUniformMatrix4x3fv:
	jmp *slot_glProgramUniformMatrix4x3fv(%rip)
lazy_glProgramUniformMatrix4x3fv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix4x3fv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix4x3fv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix4x3fv, .-glProgramUniformMatrix4x3fv
.p2align 4
.globl glProgramUniformMatrix4x3fvEXT
.type glProgramUniformMatrix4x3fvEXT, @function
glProgramUniformMatrix4x3fvEXT:
	jmp *slot_glProgramUniformMatrix4x3fvEXT(%rip)
lazy_glProgramUniformMatrix4x3fvEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glProgramUniformMatrix4x3fvEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glProgramUniformMatrix4x3fvEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glProgramUniformMatrix4x3fvEXT, .-glProgramUniformMatrix4x3fvEXT
.p2align 4
.globl glPushDebugGroup
.type glPushDebugGroup, @function
glPushDebugGroup:
	jmp *slot_glPushDebugGroup(%rip)
lazy_glPushDebugGroup:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPushDebugGroup(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPushDebugGroup(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPushDebugGroup, .-glPushDebugGroup
.p2align 4
.globl glPushDebugGroupKHR
.type glPushDebugGroupKHR, @function
glPushDebugGroupKHR:
	jmp *slot_glPushDebugGroupKHR(%rip)
lazy_glPushDebugGroupKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPushDebugGroupKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPushDebugGroupKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPushDebugGroupKHR, .-glPushDebugGroupKHR
.p2align 4
.globl glPushGroupMarkerEXT
.type glPushGroupMarkerEXT, @function
glPushGroupMarkerEXT:
	jmp *slot_glPushGroupMarkerEXT(%rip)
lazy_glPushGroupMarkerEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glPushGroupMarkerEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glPushGroupMarkerEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glPushGroupMarkerEXT, .-glPushGroupMarkerEXT
.p2align 4
.globl glQueryCounterEXT
.type glQueryCounterEXT, @function
glQueryCounterEXT:
	jmp *slot_glQueryCounterEXT(%rip)
lazy_glQueryCounterEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glQueryCounterEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glQueryCounterEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glQueryCounterEXT, .-glQueryCounterEXT
.p2align 4
.globl glRasterSamplesEXT
.type glRasterSamplesEXT, @function
glRasterSamplesEXT:
	jmp *slot_glRasterSamplesEXT(%rip)
lazy_glRasterSamplesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glRasterSamplesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glRasterSamplesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glRasterSamplesEXT, .-glRasterSamplesEXT
.p2align 4
.globl glReadBufferIndexedEXT
.type glReadBufferIndexedEXT, @function
glReadBufferIndexedEXT:
	jmp *slot_glReadBufferIndexedEXT(%rip)
lazy_glReadBufferIndexedEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glReadBufferIndexedEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glReadBufferIndexedEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glReadBufferIndexedEXT, .-glReadBufferIndexedEXT
.p2align 4
.globl glReadBufferNV
.type glReadBufferNV, @function
glReadBufferNV:
	jmp *slot_glReadBufferNV(%rip)
lazy_glReadBufferNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glReadBufferNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glReadBufferNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glReadBufferNV, .-glReadBufferNV
.p2align 4
.globl glReadnPixels
.type glReadnPixels, @function
glReadnPixels:
	jmp *slot_glReadnPixels(%rip)
lazy_glReadnPixels:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glReadnPixels(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glReadnPixels(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glReadnPixels, .-glReadnPixels
.p2align 4
.globl glReadnPixelsEXT
.type glReadnPixelsEXT, @function
glReadnPixelsEXT:
	jmp *slot_glReadnPixelsEXT(%rip)
lazy_glReadnPixelsEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glReadnPixelsEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glReadnPixelsEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glReadnPixelsEXT, .-glReadnPixelsEXT
.p2align 4
.globl glReadnPixelsKHR
.type glReadnPixelsKHR, @function
glReadnPixelsKHR:
	jmp *slot_glReadnPixelsKHR(%rip)
lazy_glReadnPixelsKHR:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glReadnPixelsKHR(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glReadnPixelsKHR(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glReadnPixelsKHR, .-glReadnPixelsKHR
.p2align 4
.globl glReleaseKeyedMutexWin32EXT
.type glReleaseKeyedMutexWin32EXT, @function
glReleaseKeyedMutexWin32EXT:
	jmp *slot_glReleaseKeyedMutexWin32EXT(%rip)
lazy_glReleaseKeyedMutexWin32EXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glReleaseKeyedMutexWin32EXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glReleaseKeyedMutexWin32EXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glReleaseKeyedMutexWin32EXT, .-glReleaseKeyedMutexWin32EXT
.p2align 4
.globl glRenderbufferStorageMultisampleANGLE
.type glRenderbufferStorageMultisampleANGLE, @function
glRenderbufferStorageMultisampleANGLE:
	jmp *slot_glRenderbufferStorageMultisampleANGLE(%rip)
lazy_glRenderbufferStorageMultisampleANGLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glRenderbufferStorageMultisampleANGLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glRenderbufferStorageMultisampleANGLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glRenderbufferStorageMultisampleANGLE, .-glRenderbufferStorageMultisampleANGLE
.p2align 4
.globl glRenderbufferStorageMultisampleAPPLE
.type glRenderbufferStorageMultisampleAPPLE, @function
glRenderbufferStorageMultisampleAPPLE:
	jmp *slot_glRenderbufferStorageMultisampleAPPLE(%rip)
lazy_glRenderbufferStorageMultisampleAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glRenderbufferStorageMultisampleAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glRenderbufferStorageMultisampleAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glRenderbufferStorageMultisampleAPPLE, .-glRenderbufferStorageMultisampleAPPLE
.p2align 4
.globl glRenderbufferStorageMultisampleEXT
.type glRenderbufferStorageMultisampleEXT, @function
glRenderbufferStorageMultisampleEXT:
	jmp *slot_glRenderbufferStorageMultisampleEXT(%rip)
lazy_glRenderbufferStorageMultisampleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glRenderbufferStorageMultisampleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glRenderbufferStorageMultisampleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glRenderbufferStorageMultisampleEXT, .-glRenderbufferStorageMultisampleEXT
.p2align 4
.globl glRenderbufferStorageMultisampleIMG
.type glRenderbufferStorageMultisampleIMG, @function
glRenderbufferStorageMultisampleIMG:
	jmp *slot_glRenderbufferStorageMultisampleIMG(%rip)
lazy_glRenderbufferStorageMultisampleIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glRenderbufferStorageMultisampleIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glRenderbufferStorageMultisampleIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glRenderbufferStorageMultisampleIMG, .-glRenderbufferStorageMultisampleIMG
.p2align 4
.globl glRenderbufferStorageMultisampleNV
.type glRenderbufferStorageMultisampleNV, @function
glRenderbufferStorageMultisampleNV:
	jmp *slot_glRenderbufferStorageMultisampleNV(%rip)
lazy_glRenderbufferStorageMultisampleNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glRenderbufferStorageMultisampleNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glRenderbufferStorageMultisampleNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glRenderbufferStorageMultisampleNV, .-glRenderbufferStorageMultisampleNV
.p2align 4
.globl glResolveDepthValuesNV
.type glResolveDepthValuesNV, @function
glResolveDepthValuesNV:
	jmp *slot_glResolveDepthValuesNV(%rip)
lazy_glResolveDepthValuesNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glResolveDepthValuesNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glResolveDepthValuesNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glResolveDepthValuesNV, .-glResolveDepthValuesNV
.p2align 4
.globl glResolveMultisampleFramebufferAPPLE
.type glResolveMultisampleFramebufferAPPLE, @function
glResolveMultisampleFramebufferAPPLE:
	jmp *slot_glResolveMultisampleFramebufferAPPLE(%rip)
lazy_glResolveMultisampleFramebufferAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glResolveMultisampleFramebufferAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glResolveMultisampleFramebufferAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glResolveMultisampleFramebufferAPPLE, .-glResolveMultisampleFramebufferAPPLE
.p2align 4
.globl glSampleMaski
.type glSampleMaski, @function
glSampleMaski:
	jmp *slot_glSampleMaski(%rip)
lazy_glSampleMaski:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSampleMaski(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSampleMaski(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSampleMaski, .-glSampleMaski
.p2align 4
.globl glSamplerParameterIiv
.type glSamplerParameterIiv, @function
glSamplerParameterIiv:
	jmp *slot_glSamplerParameterIiv(%rip)
lazy_glSamplerParameterIiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSamplerParameterIiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSamplerParameterIiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSamplerParameterIiv, .-glSamplerParameterIiv
.p2align 4
.globl glSamplerParameterIivEXT
.type glSamplerParameterIivEXT, @function
glSamplerParameterIivEXT:
	jmp *slot_glSamplerParameterIivEXT(%rip)
lazy_glSamplerParameterIivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSamplerParameterIivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSamplerParameterIivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSamplerParameterIivEXT, .-glSamplerParameterIivEXT
.p2align 4
.globl glSamplerParameterIivOES
.type glSamplerParameterIivOES, @function
glSamplerParameterIivOES:
	jmp *slot_glSamplerParameterIivOES(%rip)
lazy_glSamplerParameterIivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSamplerParameterIivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSamplerParameterIivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSamplerParameterIivOES, .-glSamplerParameterIivOES
.p2align 4
.globl glSamplerParameterIuiv
.type glSamplerParameterIuiv, @function
glSamplerParameterIuiv:
	jmp *slot_glSamplerParameterIuiv(%rip)
lazy_glSamplerParameterIuiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSamplerParameterIuiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSamplerParameterIuiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSamplerParameterIuiv, .-glSamplerParameterIuiv
.p2align 4
.globl glSamplerParameterIuivEXT
.type glSamplerParameterIuivEXT, @function
glSamplerParameterIuivEXT:
	jmp *slot_glSamplerParameterIuivEXT(%rip)
lazy_glSamplerParameterIuivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSamplerParameterIuivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSamplerParameterIuivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSamplerParameterIuivEXT, .-glSamplerParameterIuivEXT
.p2align 4
.globl glSamplerParameterIuivOES
.type glSamplerParameterIuivOES, @function
glSamplerParameterIuivOES:
	jmp *slot_glSamplerParameterIuivOES(%rip)
lazy_glSamplerParameterIuivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSamplerParameterIuivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSamplerParameterIuivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSamplerParameterIuivOES, .-glSamplerParameterIuivOES
.p2align 4
.globl glScissorArrayvNV
.type glScissorArrayvNV, @function
glScissorArrayvNV:
	jmp *slot_glScissorArrayvNV(%rip)
lazy_glScissorArrayvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glScissorArrayvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glScissorArrayvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glScissorArrayvNV, .-glScissorArrayvNV
.p2align 4
.globl glScissorArrayvOES
.type glScissorArrayvOES, @function
glScissorArrayvOES:
	jmp *slot_glScissorArrayvOES(%rip)
lazy_glScissorArrayvOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glScissorArrayvOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glScissorArrayvOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glScissorArrayvOES, .-glScissorArrayvOES
.p2align 4
.globl glScissorIndexedNV
.type glScissorIndexedNV, @function
glScissorIndexedNV:
	jmp *slot_glScissorIndexedNV(%rip)
lazy_glScissorIndexedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glScissorIndexedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glScissorIndexedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glScissorIndexedNV, .-glScissorIndexedNV
.p2align 4
.globl glScissorIndexedOES
.type glScissorIndexedOES, @function
glScissorIndexedOES:
	jmp *slot_glScissorIndexedOES(%rip)
lazy_glScissorIndexedOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glScissorIndexedOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glScissorIndexedOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glScissorIndexedOES, .-glScissorIndexedOES
.p2align 4
.globl glScissorIndexedvNV
.type glScissorIndexedvNV, @function
glScissorIndexedvNV:
	jmp *slot_glScissorIndexedvNV(%rip)
lazy_glScissorIndexedvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glScissorIndexedvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glScissorIndexedvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glScissorIndexedvNV, .-glScissorIndexedvNV
.p2align 4
.globl glScissorIndexedvOES
.type glScissorIndexedvOES, @function
glScissorIndexedvOES:
	jmp *slot_glScissorIndexedvOES(%rip)
lazy_glScissorIndexedvOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glScissorIndexedvOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glScissorIndexedvOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glScissorIndexedvOES, .-glScissorIndexedvOES
.p2align 4
.globl glSelectPerfMonitorCountersAMD
.type glSelectPerfMonitorCountersAMD, @function
glSelectPerfMonitorCountersAMD:
	jmp *slot_glSelectPerfMonitorCountersAMD(%rip)
lazy_glSelectPerfMonitorCountersAMD:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSelectPerfMonitorCountersAMD(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSelectPerfMonitorCountersAMD(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSelectPerfMonitorCountersAMD, .-glSelectPerfMonitorCountersAMD
.p2align 4
.globl glSemaphoreParameterui64vEXT
.type glSemaphoreParameterui64vEXT, @function
glSemaphoreParameterui64vEXT:
	jmp *slot_glSemaphoreParameterui64vEXT(%rip)
lazy_glSemaphoreParameterui64vEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSemaphoreParameterui64vEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSemaphoreParameterui64vEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSemaphoreParameterui64vEXT, .-glSemaphoreParameterui64vEXT
.p2align 4
.globl glSetFenceNV
.type glSetFenceNV, @function
glSetFenceNV:
	jmp *slot_glSetFenceNV(%rip)
lazy_glSetFenceNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSetFenceNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSetFenceNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSetFenceNV, .-glSetFenceNV
.p2align 4
.globl glSignalSemaphoreEXT
.type glSignalSemaphoreEXT, @function
glSignalSemaphoreEXT:
	jmp *slot_glSignalSemaphoreEXT(%rip)
lazy_glSignalSemaphoreEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSignalSemaphoreEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSignalSemaphoreEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSignalSemaphoreEXT, .-glSignalSemaphoreEXT
.p2align 4
.globl glSignalVkFenceNV
.type glSignalVkFenceNV, @function
glSignalVkFenceNV:
	jmp *slot_glSignalVkFenceNV(%rip)
lazy_glSignalVkFenceNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSignalVkFenceNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSignalVkFenceNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSignalVkFenceNV, .-glSignalVkFenceNV
.p2align 4
.globl glSignalVkSemaphoreNV
.type glSignalVkSemaphoreNV, @function
glSignalVkSemaphoreNV:
	jmp *slot_glSignalVkSemaphoreNV(%rip)
lazy_glSignalVkSemaphoreNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSignalVkSemaphoreNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSignalVkSemaphoreNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSignalVkSemaphoreNV, .-glSignalVkSemaphoreNV
.p2align 4
.globl glStartTilingQCOM
.type glStartTilingQCOM, @function
glStartTilingQCOM:
	jmp *slot_glStartTilingQCOM(%rip)
lazy_glStartTilingQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStartTilingQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStartTilingQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStartTilingQCOM, .-glStartTilingQCOM
.p2align 4
.globl glStencilFillPathInstancedNV
.type glStencilFillPathInstancedNV, @function
glStencilFillPathInstancedNV:
	jmp *slot_glStencilFillPathInstancedNV(%rip)
lazy_glStencilFillPathInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilFillPathInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilFillPathInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilFillPathInstancedNV, .-glStencilFillPathInstancedNV
.p2align 4
.globl glStencilFillPathNV
.type glStencilFillPathNV, @function
glStencilFillPathNV:
	jmp *slot_glStencilFillPathNV(%rip)
lazy_glStencilFillPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilFillPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilFillPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilFillPathNV, .-glStencilFillPathNV
.p2align 4
.globl glStencilStrokePathInstancedNV
.type glStencilStrokePathInstancedNV, @function
glStencilStrokePathInstancedNV:
	jmp *slot_glStencilStrokePathInstancedNV(%rip)
lazy_glStencilStrokePathInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilStrokePathInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilStrokePathInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilStrokePathInstancedNV, .-glStencilStrokePathInstancedNV
.p2align 4
.globl glStencilStrokePathNV
.type glStencilStrokePathNV, @function
glStencilStrokePathNV:
	jmp *slot_glStencilStrokePathNV(%rip)
lazy_glStencilStrokePathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilStrokePathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilStrokePathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilStrokePathNV, .-glStencilStrokePathNV
.p2align 4
.globl glStencilThenCoverFillPathInstancedNV
.type glStencilThenCoverFillPathInstancedNV, @function
glStencilThenCoverFillPathInstancedNV:
	jmp *slot_glStencilThenCoverFillPathInstancedNV(%rip)
lazy_glStencilThenCoverFillPathInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilThenCoverFillPathInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilThenCoverFillPathInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilThenCoverFillPathInstancedNV, .-glStencilThenCoverFillPathInstancedNV
.p2align 4
.globl glStencilThenCoverFillPathNV
.type glStencilThenCoverFillPathNV, @function
glStencilThenCoverFillPathNV:
	jmp *slot_glStencilThenCoverFillPathNV(%rip)
lazy_glStencilThenCoverFillPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilThenCoverFillPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilThenCoverFillPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilThenCoverFillPathNV, .-glStencilThenCoverFillPathNV
.p2align 4
.globl glStencilThenCoverStrokePathInstancedNV
.type glStencilThenCoverStrokePathInstancedNV, @function
glStencilThenCoverStrokePathInstancedNV:
	jmp *slot_glStencilThenCoverStrokePathInstancedNV(%rip)
lazy_glStencilThenCoverStrokePathInstancedNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilThenCoverStrokePathInstancedNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilThenCoverStrokePathInstancedNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilThenCoverStrokePathInstancedNV, .-glStencilThenCoverStrokePathInstancedNV
.p2align 4
.globl glStencilThenCoverStrokePathNV
.type glStencilThenCoverStrokePathNV, @function
glStencilThenCoverStrokePathNV:
	jmp *slot_glStencilThenCoverStrokePathNV(%rip)
lazy_glStencilThenCoverStrokePathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glStencilThenCoverStrokePathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glStencilThenCoverStrokePathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glStencilThenCoverStrokePathNV, .-glStencilThenCoverStrokePathNV
.p2align 4
.globl glSubpixelPrecisionBiasNV
.type glSubpixelPrecisionBiasNV, @function
glSubpixelPrecisionBiasNV:
	jmp *slot_glSubpixelPrecisionBiasNV(%rip)
lazy_glSubpixelPrecisionBiasNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glSubpixelPrecisionBiasNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glSubpixelPrecisionBiasNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glSubpixelPrecisionBiasNV, .-glSubpixelPrecisionBiasNV
.p2align 4
.globl glTestFenceNV
.type glTestFenceNV, @function
glTestFenceNV:
	jmp *slot_glTestFenceNV(%rip)
lazy_glTestFenceNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTestFenceNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTestFenceNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTestFenceNV, .-glTestFenceNV
.p2align 4
.globl glTexBuffer
.type glTexBuffer, @function
glTexBuffer:
	jmp *slot_glTexBuffer(%rip)
lazy_glTexBuffer:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexBuffer(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexBuffer(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexBuffer, .-glTexBuffer
.p2align 4
.globl glTexBufferEXT
.type glTexBufferEXT, @function
glTexBufferEXT:
	jmp *slot_glTexBufferEXT(%rip)
lazy_glTexBufferEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexBufferEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexBufferEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexBufferEXT, .-glTexBufferEXT
.p2align 4
.globl glTexBufferOES
.type glTexBufferOES, @function
glTexBufferOES:
	jmp *slot_glTexBufferOES(%rip)
lazy_glTexBufferOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexBufferOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexBufferOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexBufferOES, .-glTexBufferOES
.p2align 4
.globl glTexBufferRange
.type glTexBufferRange, @function
glTexBufferRange:
	jmp *slot_glTexBufferRange(%rip)
lazy_glTexBufferRange:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexBufferRange(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexBufferRange(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexBufferRange, .-glTexBufferRange
.p2align 4
.globl glTexBufferRangeEXT
.type glTexBufferRangeEXT, @function
glTexBufferRangeEXT:
	jmp *slot_glTexBufferRangeEXT(%rip)
lazy_glTexBufferRangeEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexBufferRangeEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexBufferRangeEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexBufferRangeEXT, .-glTexBufferRangeEXT
.p2align 4
.globl glTexBufferRangeOES
.type glTexBufferRangeOES, @function
glTexBufferRangeOES:
	jmp *slot_glTexBufferRangeOES(%rip)
lazy_glTexBufferRangeOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexBufferRangeOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexBufferRangeOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexBufferRangeOES, .-glTexBufferRangeOES
.p2align 4
.globl glTexImage3DOES
.type glTexImage3DOES, @function
glTexImage3DOES:
	jmp *slot_glTexImage3DOES(%rip)
lazy_glTexImage3DOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexImage3DOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexImage3DOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexImage3DOES, .-glTexImage3DOES
.p2align 4
.globl glTexPageCommitmentEXT
.type glTexPageCommitmentEXT, @function
glTexPageCommitmentEXT:
	jmp *slot_glTexPageCommitmentEXT(%rip)
lazy_glTexPageCommitmentEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexPageCommitmentEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexPageCommitmentEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexPageCommitmentEXT, .-glTexPageCommitmentEXT
.p2align 4
.globl glTexParameterIiv
.type glTexParameterIiv, @function
glTexParameterIiv:
	jmp *slot_glTexParameterIiv(%rip)
lazy_glTexParameterIiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexParameterIiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexParameterIiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexParameterIiv, .-glTexParameterIiv
.p2align 4
.globl glTexParameterIivEXT
.type glTexParameterIivEXT, @function
glTexParameterIivEXT:
	jmp *slot_glTexParameterIivEXT(%rip)
lazy_glTexParameterIivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexParameterIivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexParameterIivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexParameterIivEXT, .-glTexParameterIivEXT
.p2align 4
.globl glTexParameterIivOES
.type glTexParameterIivOES, @function
glTexParameterIivOES:
	jmp *slot_glTexParameterIivOES(%rip)
lazy_glTexParameterIivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexParameterIivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexParameterIivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexParameterIivOES, .-glTexParameterIivOES
.p2align 4
.globl glTexParameterIuiv
.type glTexParameterIuiv, @function
glTexParameterIuiv:
	jmp *slot_glTexParameterIuiv(%rip)
lazy_glTexParameterIuiv:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexParameterIuiv(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexParameterIuiv(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexParameterIuiv, .-glTexParameterIuiv
.p2align 4
.globl glTexParameterIuivEXT
.type glTexParameterIuivEXT, @function
glTexParameterIuivEXT:
	jmp *slot_glTexParameterIuivEXT(%rip)
lazy_glTexParameterIuivEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexParameterIuivEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexParameterIuivEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexParameterIuivEXT, .-glTexParameterIuivEXT
.p2align 4
.globl glTexParameterIuivOES
.type glTexParameterIuivOES, @function
glTexParameterIuivOES:
	jmp *slot_glTexParameterIuivOES(%rip)
lazy_glTexParameterIuivOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexParameterIuivOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexParameterIuivOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexParameterIuivOES, .-glTexParameterIuivOES
.p2align 4
.globl glTexStorage1DEXT
.type glTexStorage1DEXT, @function
glTexStorage1DEXT:
	jmp *slot_glTexStorage1DEXT(%rip)
lazy_glTexStorage1DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorage1DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorage1DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorage1DEXT, .-glTexStorage1DEXT
.p2align 4
.globl glTexStorage2DEXT
.type glTexStorage2DEXT, @function
glTexStorage2DEXT:
	jmp *slot_glTexStorage2DEXT(%rip)
lazy_glTexStorage2DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorage2DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorage2DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorage2DEXT, .-glTexStorage2DEXT
.p2align 4
.globl glTexStorage2DMultisample
.type glTexStorage2DMultisample, @function
glTexStorage2DMultisample:
	jmp *slot_glTexStorage2DMultisample(%rip)
lazy_glTexStorage2DMultisample:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorage2DMultisample(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorage2DMultisample(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorage2DMultisample, .-glTexStorage2DMultisample
.p2align 4
.globl glTexStorage3DEXT
.type glTexStorage3DEXT, @function
glTexStorage3DEXT:
	jmp *slot_glTexStorage3DEXT(%rip)
lazy_glTexStorage3DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorage3DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorage3DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorage3DEXT, .-glTexStorage3DEXT
.p2align 4
.globl glTexStorage3DMultisample
.type glTexStorage3DMultisample, @function
glTexStorage3DMultisample:
	jmp *slot_glTexStorage3DMultisample(%rip)
lazy_glTexStorage3DMultisample:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorage3DMultisample(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorage3DMultisample(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorage3DMultisample, .-glTexStorage3DMultisample
.p2align 4
.globl glTexStorage3DMultisampleOES
.type glTexStorage3DMultisampleOES, @function
glTexStorage3DMultisampleOES:
	jmp *slot_glTexStorage3DMultisampleOES(%rip)
lazy_glTexStorage3DMultisampleOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorage3DMultisampleOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorage3DMultisampleOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorage3DMultisampleOES, .-glTexStorage3DMultisampleOES
.p2align 4
.globl glTexStorageMem2DEXT
.type glTexStorageMem2DEXT, @function
glTexStorageMem2DEXT:
	jmp *slot_glTexStorageMem2DEXT(%rip)
lazy_glTexStorageMem2DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorageMem2DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorageMem2DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorageMem2DEXT, .-glTexStorageMem2DEXT
.p2align 4
.globl glTexStorageMem2DMultisampleEXT
.type glTexStorageMem2DMultisampleEXT, @function
glTexStorageMem2DMultisampleEXT:
	jmp *slot_glTexStorageMem2DMultisampleEXT(%rip)
lazy_glTexStorageMem2DMultisampleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorageMem2DMultisampleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorageMem2DMultisampleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorageMem2DMultisampleEXT, .-glTexStorageMem2DMultisampleEXT
.p2align 4
.globl glTexStorageMem3DEXT
.type glTexStorageMem3DEXT, @function
glTexStorageMem3DEXT:
	jmp *slot_glTexStorageMem3DEXT(%rip)
lazy_glTexStorageMem3DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorageMem3DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorageMem3DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorageMem3DEXT, .-glTexStorageMem3DEXT
.p2align 4
.globl glTexStorageMem3DMultisampleEXT
.type glTexStorageMem3DMultisampleEXT, @function
glTexStorageMem3DMultisampleEXT:
	jmp *slot_glTexStorageMem3DMultisampleEXT(%rip)
lazy_glTexStorageMem3DMultisampleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexStorageMem3DMultisampleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexStorageMem3DMultisampleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexStorageMem3DMultisampleEXT, .-glTexStorageMem3DMultisampleEXT
.p2align 4
.globl glTexSubImage3DOES
.type glTexSubImage3DOES, @function
glTexSubImage3DOES:
	jmp *slot_glTexSubImage3DOES(%rip)
lazy_glTexSubImage3DOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTexSubImage3DOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTexSubImage3DOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTexSubImage3DOES, .-glTexSubImage3DOES
.p2align 4
.globl glTextureFoveationParametersQCOM
.type glTextureFoveationParametersQCOM, @function
glTextureFoveationParametersQCOM:
	jmp *slot_glTextureFoveationParametersQCOM(%rip)
lazy_glTextureFoveationParametersQCOM:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureFoveationParametersQCOM(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureFoveationParametersQCOM(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureFoveationParametersQCOM, .-glTextureFoveationParametersQCOM
.p2align 4
.globl glTextureStorage1DEXT
.type glTextureStorage1DEXT, @function
glTextureStorage1DEXT:
	jmp *slot_glTextureStorage1DEXT(%rip)
lazy_glTextureStorage1DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorage1DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorage1DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorage1DEXT, .-glTextureStorage1DEXT
.p2align 4
.globl glTextureStorage2DEXT
.type glTextureStorage2DEXT, @function
glTextureStorage2DEXT:
	jmp *slot_glTextureStorage2DEXT(%rip)
lazy_glTextureStorage2DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorage2DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorage2DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorage2DEXT, .-glTextureStorage2DEXT
.p2align 4
.globl glTextureStorage3DEXT
.type glTextureStorage3DEXT, @function
glTextureStorage3DEXT:
	jmp *slot_glTextureStorage3DEXT(%rip)
lazy_glTextureStorage3DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorage3DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorage3DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorage3DEXT, .-glTextureStorage3DEXT
.p2align 4
.globl glTextureStorageMem2DEXT
.type glTextureStorageMem2DEXT, @function
glTextureStorageMem2DEXT:
	jmp *slot_glTextureStorageMem2DEXT(%rip)
lazy_glTextureStorageMem2DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorageMem2DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorageMem2DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorageMem2DEXT, .-glTextureStorageMem2DEXT
.p2align 4
.globl glTextureStorageMem2DMultisampleEXT
.type glTextureStorageMem2DMultisampleEXT, @function
glTextureStorageMem2DMultisampleEXT:
	jmp *slot_glTextureStorageMem2DMultisampleEXT(%rip)
lazy_glTextureStorageMem2DMultisampleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorageMem2DMultisampleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorageMem2DMultisampleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorageMem2DMultisampleEXT, .-glTextureStorageMem2DMultisampleEXT
.p2align 4
.globl glTextureStorageMem3DEXT
.type glTextureStorageMem3DEXT, @function
glTextureStorageMem3DEXT:
	jmp *slot_glTextureStorageMem3DEXT(%rip)
lazy_glTextureStorageMem3DEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorageMem3DEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorageMem3DEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorageMem3DEXT, .-glTextureStorageMem3DEXT
.p2align 4
.globl glTextureStorageMem3DMultisampleEXT
.type glTextureStorageMem3DMultisampleEXT, @function
glTextureStorageMem3DMultisampleEXT:
	jmp *slot_glTextureStorageMem3DMultisampleEXT(%rip)
lazy_glTextureStorageMem3DMultisampleEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureStorageMem3DMultisampleEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureStorageMem3DMultisampleEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureStorageMem3DMultisampleEXT, .-glTextureStorageMem3DMultisampleEXT
.p2align 4
.globl glTextureViewEXT
.type glTextureViewEXT, @function
glTextureViewEXT:
	jmp *slot_glTextureViewEXT(%rip)
lazy_glTextureViewEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureViewEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureViewEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureViewEXT, .-glTextureViewEXT
.p2align 4
.globl glTextureViewOES
.type glTextureViewOES, @function
glTextureViewOES:
	jmp *slot_glTextureViewOES(%rip)
lazy_glTextureViewOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTextureViewOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTextureViewOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTextureViewOES, .-glTextureViewOES
.p2align 4
.globl glTransformPathNV
.type glTransformPathNV, @function
glTransformPathNV:
	jmp *slot_glTransformPathNV(%rip)
lazy_glTransformPathNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glTransformPathNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glTransformPathNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glTransformPathNV, .-glTransformPathNV
.p2align 4
.globl glUniform1i64NV
.type glUniform1i64NV, @function
glUniform1i64NV:
	jmp *slot_glUniform1i64NV(%rip)
lazy_glUniform1i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform1i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform1i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform1i64NV, .-glUniform1i64NV
.p2align 4
.globl glUniform1i64vNV
.type glUniform1i64vNV, @function
glUniform1i64vNV:
	jmp *slot_glUniform1i64vNV(%rip)
lazy_glUniform1i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform1i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform1i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform1i64vNV, .-glUniform1i64vNV
.p2align 4
.globl glUniform1ui64NV
.type glUniform1ui64NV, @function
glUniform1ui64NV:
	jmp *slot_glUniform1ui64NV(%rip)
lazy_glUniform1ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform1ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform1ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform1ui64NV, .-glUniform1ui64NV
.p2align 4
.globl glUniform1ui64vNV
.type glUniform1ui64vNV, @function
glUniform1ui64vNV:
	jmp *slot_glUniform1ui64vNV(%rip)
lazy_glUniform1ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform1ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform1ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform1ui64vNV, .-glUniform1ui64vNV
.p2align 4
.globl glUniform2i64NV
.type glUniform2i64NV, @function
glUniform2i64NV:
	jmp *slot_glUniform2i64NV(%rip)
lazy_glUniform2i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform2i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform2i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform2i64NV, .-glUniform2i64NV
.p2align 4
.globl glUniform2i64vNV
.type glUniform2i64vNV, @function
glUniform2i64vNV:
	jmp *slot_glUniform2i64vNV(%rip)
lazy_glUniform2i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform2i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform2i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform2i64vNV, .-glUniform2i64vNV
.p2align 4
.globl glUniform2ui64NV
.type glUniform2ui64NV, @function
glUniform2ui64NV:
	jmp *slot_glUniform2ui64NV(%rip)
lazy_glUniform2ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform2ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform2ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform2ui64NV, .-glUniform2ui64NV
.p2align 4
.globl glUniform2ui64vNV
.type glUniform2ui64vNV, @function
glUniform2ui64vNV:
	jmp *slot_glUniform2ui64vNV(%rip)
lazy_glUniform2ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform2ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform2ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform2ui64vNV, .-glUniform2ui64vNV
.p2align 4
.globl glUniform3i64NV
.type glUniform3i64NV, @function
glUniform3i64NV:
	jmp *slot_glUniform3i64NV(%rip)
lazy_glUniform3i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform3i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform3i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform3i64NV, .-glUniform3i64NV
.p2align 4
.globl glUniform3i64vNV
.type glUniform3i64vNV, @function
glUniform3i64vNV:
	jmp *slot_glUniform3i64vNV(%rip)
lazy_glUniform3i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform3i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform3i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform3i64vNV, .-glUniform3i64vNV
.p2align 4
.globl glUniform3ui64NV
.type glUniform3ui64NV, @function
glUniform3ui64NV:
	jmp *slot_glUniform3ui64NV(%rip)
lazy_glUniform3ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform3ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform3ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform3ui64NV, .-glUniform3ui64NV
.p2align 4
.globl glUniform3ui64vNV
.type glUniform3ui64vNV, @function
glUniform3ui64vNV:
	jmp *slot_glUniform3ui64vNV(%rip)
lazy_glUniform3ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform3ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform3ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform3ui64vNV, .-glUniform3ui64vNV
.p2align 4
.globl glUniform4i64NV
.type glUniform4i64NV, @function
glUniform4i64NV:
	jmp *slot_glUniform4i64NV(%rip)
lazy_glUniform4i64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform4i64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform4i64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform4i64NV, .-glUniform4i64NV
.p2align 4
.globl glUniform4i64vNV
.type glUniform4i64vNV, @function
glUniform4i64vNV:
	jmp *slot_glUniform4i64vNV(%rip)
lazy_glUniform4i64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform4i64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform4i64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform4i64vNV, .-glUniform4i64vNV
.p2align 4
.globl glUniform4ui64NV
.type glUniform4ui64NV, @function
glUniform4ui64NV:
	jmp *slot_glUniform4ui64NV(%rip)
lazy_glUniform4ui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform4ui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform4ui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform4ui64NV, .-glUniform4ui64NV
.p2align 4
.globl glUniform4ui64vNV
.type glUniform4ui64vNV, @function
glUniform4ui64vNV:
	jmp *slot_glUniform4ui64vNV(%rip)
lazy_glUniform4ui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniform4ui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniform4ui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniform4ui64vNV, .-glUniform4ui64vNV
.p2align 4
.globl glUniformHandleui64IMG
.type glUniformHandleui64IMG, @function
glUniformHandleui64IMG:
	jmp *slot_glUniformHandleui64IMG(%rip)
lazy_glUniformHandleui64IMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformHandleui64IMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformHandleui64IMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformHandleui64IMG, .-glUniformHandleui64IMG
.p2align 4
.globl glUniformHandleui64NV
.type glUniformHandleui64NV, @function
glUniformHandleui64NV:
	jmp *slot_glUniformHandleui64NV(%rip)
lazy_glUniformHandleui64NV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformHandleui64NV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformHandleui64NV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformHandleui64NV, .-glUniformHandleui64NV
.p2align 4
.globl glUniformHandleui64vIMG
.type glUniformHandleui64vIMG, @function
glUniformHandleui64vIMG:
	jmp *slot_glUniformHandleui64vIMG(%rip)
lazy_glUniformHandleui64vIMG:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformHandleui64vIMG(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformHandleui64vIMG(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformHandleui64vIMG, .-glUniformHandleui64vIMG
.p2align 4
.globl glUniformHandleui64vNV
.type glUniformHandleui64vNV, @function
glUniformHandleui64vNV:
	jmp *slot_glUniformHandleui64vNV(%rip)
lazy_glUniformHandleui64vNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformHandleui64vNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformHandleui64vNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformHandleui64vNV, .-glUniformHandleui64vNV
.p2align 4
.globl glUniformMatrix2x3fvNV
.type glUniformMatrix2x3fvNV, @function
glUniformMatrix2x3fvNV:
	jmp *slot_glUniformMatrix2x3fvNV(%rip)
lazy_glUniformMatrix2x3fvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformMatrix2x3fvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformMatrix2x3fvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformMatrix2x3fvNV, .-glUniformMatrix2x3fvNV
.p2align 4
.globl glUniformMatrix2x4fvNV
.type glUniformMatrix2x4fvNV, @function
glUniformMatrix2x4fvNV:
	jmp *slot_glUniformMatrix2x4fvNV(%rip)
lazy_glUniformMatrix2x4fvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformMatrix2x4fvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformMatrix2x4fvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformMatrix2x4fvNV, .-glUniformMatrix2x4fvNV
.p2align 4
.globl glUniformMatrix3x2fvNV
.type glUniformMatrix3x2fvNV, @function
glUniformMatrix3x2fvNV:
	jmp *slot_glUniformMatrix3x2fvNV(%rip)
lazy_glUniformMatrix3x2fvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformMatrix3x2fvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformMatrix3x2fvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformMatrix3x2fvNV, .-glUniformMatrix3x2fvNV
.p2align 4
.globl glUniformMatrix3x4fvNV
.type glUniformMatrix3x4fvNV, @function
glUniformMatrix3x4fvNV:
	jmp *slot_glUniformMatrix3x4fvNV(%rip)
lazy_glUniformMatrix3x4fvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformMatrix3x4fvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformMatrix3x4fvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformMatrix3x4fvNV, .-glUniformMatrix3x4fvNV
.p2align 4
.globl glUniformMatrix4x2fvNV
.type glUniformMatrix4x2fvNV, @function
glUniformMatrix4x2fvNV:
	jmp *slot_glUniformMatrix4x2fvNV(%rip)
lazy_glUniformMatrix4x2fvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformMatrix4x2fvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformMatrix4x2fvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformMatrix4x2fvNV, .-glUniformMatrix4x2fvNV
.p2align 4
.globl glUniformMatrix4x3fvNV
.type glUniformMatrix4x3fvNV, @function
glUniformMatrix4x3fvNV:
	jmp *slot_glUniformMatrix4x3fvNV(%rip)
lazy_glUniformMatrix4x3fvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUniformMatrix4x3fvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUniformMatrix4x3fvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUniformMatrix4x3fvNV, .-glUniformMatrix4x3fvNV
.p2align 4
.globl glUnmapBufferOES
.type glUnmapBufferOES, @function
glUnmapBufferOES:
	jmp *slot_glUnmapBufferOES(%rip)
lazy_glUnmapBufferOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUnmapBufferOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUnmapBufferOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUnmapBufferOES, .-glUnmapBufferOES
.p2align 4
.globl glUseProgramStages
.type glUseProgramStages, @function
glUseProgramStages:
	jmp *slot_glUseProgramStages(%rip)
lazy_glUseProgramStages:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUseProgramStages(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUseProgramStages(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUseProgramStages, .-glUseProgramStages
.p2align 4
.globl glUseProgramStagesEXT
.type glUseProgramStagesEXT, @function
glUseProgramStagesEXT:
	jmp *slot_glUseProgramStagesEXT(%rip)
lazy_glUseProgramStagesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glUseProgramStagesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glUseProgramStagesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glUseProgramStagesEXT, .-glUseProgramStagesEXT
.p2align 4
.globl glValidateProgramPipeline
.type glValidateProgramPipeline, @function
glValidateProgramPipeline:
	jmp *slot_glValidateProgramPipeline(%rip)
lazy_glValidateProgramPipeline:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glValidateProgramPipeline(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glValidateProgramPipeline(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glValidateProgramPipeline, .-glValidateProgramPipeline
.p2align 4
.globl glValidateProgramPipelineEXT
.type glValidateProgramPipelineEXT, @function
glValidateProgramPipelineEXT:
	jmp *slot_glValidateProgramPipelineEXT(%rip)
lazy_glValidateProgramPipelineEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glValidateProgramPipelineEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glValidateProgramPipelineEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glValidateProgramPipelineEXT, .-glValidateProgramPipelineEXT
.p2align 4
.globl glVertexAttribBinding
.type glVertexAttribBinding, @function
glVertexAttribBinding:
	jmp *slot_glVertexAttribBinding(%rip)
lazy_glVertexAttribBinding:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexAttribBinding(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexAttribBinding(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexAttribBinding, .-glVertexAttribBinding
.p2align 4
.globl glVertexAttribDivisorANGLE
.type glVertexAttribDivisorANGLE, @function
glVertexAttribDivisorANGLE:
	jmp *slot_glVertexAttribDivisorANGLE(%rip)
lazy_glVertexAttribDivisorANGLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexAttribDivisorANGLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexAttribDivisorANGLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexAttribDivisorANGLE, .-glVertexAttribDivisorANGLE
.p2align 4
.globl glVertexAttribDivisorEXT
.type glVertexAttribDivisorEXT, @function
glVertexAttribDivisorEXT:
	jmp *slot_glVertexAttribDivisorEXT(%rip)
lazy_glVertexAttribDivisorEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexAttribDivisorEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexAttribDivisorEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexAttribDivisorEXT, .-glVertexAttribDivisorEXT
.p2align 4
.globl glVertexAttribDivisorNV
.type glVertexAttribDivisorNV, @function
glVertexAttribDivisorNV:
	jmp *slot_glVertexAttribDivisorNV(%rip)
lazy_glVertexAttribDivisorNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexAttribDivisorNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexAttribDivisorNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexAttribDivisorNV, .-glVertexAttribDivisorNV
.p2align 4
.globl glVertexAttribFormat
.type glVertexAttribFormat, @function
glVertexAttribFormat:
	jmp *slot_glVertexAttribFormat(%rip)
lazy_glVertexAttribFormat:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexAttribFormat(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexAttribFormat(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexAttribFormat, .-glVertexAttribFormat
.p2align 4
.globl glVertexAttribIFormat
.type glVertexAttribIFormat, @function
glVertexAttribIFormat:
	jmp *slot_glVertexAttribIFormat(%rip)
lazy_glVertexAttribIFormat:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexAttribIFormat(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexAttribIFormat(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexAttribIFormat, .-glVertexAttribIFormat
.p2align 4
.globl glVertexBindingDivisor
.type glVertexBindingDivisor, @function
glVertexBindingDivisor:
	jmp *slot_glVertexBindingDivisor(%rip)
lazy_glVertexBindingDivisor:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glVertexBindingDivisor(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glVertexBindingDivisor(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glVertexBindingDivisor, .-glVertexBindingDivisor
.p2align 4
.globl glViewportArrayvNV
.type glViewportArrayvNV, @function
glViewportArrayvNV:
	jmp *slot_glViewportArrayvNV(%rip)
lazy_glViewportArrayvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportArrayvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportArrayvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportArrayvNV, .-glViewportArrayvNV
.p2align 4
.globl glViewportArrayvOES
.type glViewportArrayvOES, @function
glViewportArrayvOES:
	jmp *slot_glViewportArrayvOES(%rip)
lazy_glViewportArrayvOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportArrayvOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportArrayvOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportArrayvOES, .-glViewportArrayvOES
.p2align 4
.globl glViewportIndexedfNV
.type glViewportIndexedfNV, @function
glViewportIndexedfNV:
	jmp *slot_glViewportIndexedfNV(%rip)
lazy_glViewportIndexedfNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportIndexedfNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportIndexedfNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportIndexedfNV, .-glViewportIndexedfNV
.p2align 4
.globl glViewportIndexedfOES
.type glViewportIndexedfOES, @function
glViewportIndexedfOES:
	jmp *slot_glViewportIndexedfOES(%rip)
lazy_glViewportIndexedfOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportIndexedfOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportIndexedfOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportIndexedfOES, .-glViewportIndexedfOES
.p2align 4
.globl glViewportIndexedfvNV
.type glViewportIndexedfvNV, @function
glViewportIndexedfvNV:
	jmp *slot_glViewportIndexedfvNV(%rip)
lazy_glViewportIndexedfvNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportIndexedfvNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportIndexedfvNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportIndexedfvNV, .-glViewportIndexedfvNV
.p2align 4
.globl glViewportIndexedfvOES
.type glViewportIndexedfvOES, @function
glViewportIndexedfvOES:
	jmp *slot_glViewportIndexedfvOES(%rip)
lazy_glViewportIndexedfvOES:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportIndexedfvOES(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportIndexedfvOES(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportIndexedfvOES, .-glViewportIndexedfvOES
.p2align 4
.globl glViewportPositionWScaleNV
.type glViewportPositionWScaleNV, @function
glViewportPositionWScaleNV:
	jmp *slot_glViewportPositionWScaleNV(%rip)
lazy_glViewportPositionWScaleNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportPositionWScaleNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportPositionWScaleNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportPositionWScaleNV, .-glViewportPositionWScaleNV
.p2align 4
.globl glViewportSwizzleNV
.type glViewportSwizzleNV, @function
glViewportSwizzleNV:
	jmp *slot_glViewportSwizzleNV(%rip)
lazy_glViewportSwizzleNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glViewportSwizzleNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glViewportSwizzleNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glViewportSwizzleNV, .-glViewportSwizzleNV
.p2align 4
.globl glWaitSemaphoreEXT
.type glWaitSemaphoreEXT, @function
glWaitSemaphoreEXT:
	jmp *slot_glWaitSemaphoreEXT(%rip)
lazy_glWaitSemaphoreEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glWaitSemaphoreEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glWaitSemaphoreEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glWaitSemaphoreEXT, .-glWaitSemaphoreEXT
.p2align 4
.globl glWaitSyncAPPLE
.type glWaitSyncAPPLE, @function
glWaitSyncAPPLE:
	jmp *slot_glWaitSyncAPPLE(%rip)
lazy_glWaitSyncAPPLE:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glWaitSyncAPPLE(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glWaitSyncAPPLE(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glWaitSyncAPPLE, .-glWaitSyncAPPLE
.p2align 4
.globl glWaitVkSemaphoreNV
.type glWaitVkSemaphoreNV, @function
glWaitVkSemaphoreNV:
	jmp *slot_glWaitVkSemaphoreNV(%rip)
lazy_glWaitVkSemaphoreNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glWaitVkSemaphoreNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glWaitVkSemaphoreNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glWaitVkSemaphoreNV, .-glWaitVkSemaphoreNV
.p2align 4
.globl glWeightPathsNV
.type glWeightPathsNV, @function
glWeightPathsNV:
	jmp *slot_glWeightPathsNV(%rip)
lazy_glWeightPathsNV:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glWeightPathsNV(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glWeightPathsNV(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glWeightPathsNV, .-glWeightPathsNV
.p2align 4
.globl glWindowRectanglesEXT
.type glWindowRectanglesEXT, @function
glWindowRectanglesEXT:
	jmp *slot_glWindowRectanglesEXT(%rip)
lazy_glWindowRectanglesEXT:
	push %rdi
	push %rsi
	push %rdx
	push %rcx
	push %r8
	push %r9
	sub $136, %rsp
	movups %xmm0, 0(%rsp)
	movups %xmm1, 16(%rsp)
	movups %xmm2, 32(%rsp)
	movups %xmm3, 48(%rsp)
	movups %xmm4, 64(%rsp)
	movups %xmm5, 80(%rsp)
	movups %xmm6, 96(%rsp)
	movups %xmm7, 112(%rsp)
	lea str_glWindowRectanglesEXT(%rip), %rdi
	call shim_lazy_gl
	movups 0(%rsp), %xmm0
	movups 16(%rsp), %xmm1
	movups 32(%rsp), %xmm2
	movups 48(%rsp), %xmm3
	movups 64(%rsp), %xmm4
	movups 80(%rsp), %xmm5
	movups 96(%rsp), %xmm6
	movups 112(%rsp), %xmm7
	add $136, %rsp
	pop %r9
	pop %r8
	pop %rcx
	pop %rdx
	pop %rsi
	pop %rdi
	lea slot_glWindowRectanglesEXT(%rip), %r11
	mov %rax, (%r11)
	jmp *%rax
.size glWindowRectanglesEXT, .-glWindowRectanglesEXT
.section .data
.p2align 3
slot_glAcquireKeyedMutexWin32EXT: .quad lazy_glAcquireKeyedMutexWin32EXT
.p2align 3
slot_glActiveShaderProgram: .quad lazy_glActiveShaderProgram
.p2align 3
slot_glActiveShaderProgramEXT: .quad lazy_glActiveShaderProgramEXT
.p2align 3
slot_glAlphaFuncQCOM: .quad lazy_glAlphaFuncQCOM
.p2align 3
slot_glApplyFramebufferAttachmentCMAAINTEL: .quad lazy_glApplyFramebufferAttachmentCMAAINTEL
.p2align 3
slot_glBeginConditionalRenderNV: .quad lazy_glBeginConditionalRenderNV
.p2align 3
slot_glBeginPerfMonitorAMD: .quad lazy_glBeginPerfMonitorAMD
.p2align 3
slot_glBeginPerfQueryINTEL: .quad lazy_glBeginPerfQueryINTEL
.p2align 3
slot_glBeginQueryEXT: .quad lazy_glBeginQueryEXT
.p2align 3
slot_glBindFragDataLocationEXT: .quad lazy_glBindFragDataLocationEXT
.p2align 3
slot_glBindFragDataLocationIndexedEXT: .quad lazy_glBindFragDataLocationIndexedEXT
.p2align 3
slot_glBindImageTexture: .quad lazy_glBindImageTexture
.p2align 3
slot_glBindProgramPipeline: .quad lazy_glBindProgramPipeline
.p2align 3
slot_glBindProgramPipelineEXT: .quad lazy_glBindProgramPipelineEXT
.p2align 3
slot_glBindVertexArrayOES: .quad lazy_glBindVertexArrayOES
.p2align 3
slot_glBindVertexBuffer: .quad lazy_glBindVertexBuffer
.p2align 3
slot_glBlendBarrier: .quad lazy_glBlendBarrier
.p2align 3
slot_glBlendBarrierKHR: .quad lazy_glBlendBarrierKHR
.p2align 3
slot_glBlendBarrierNV: .quad lazy_glBlendBarrierNV
.p2align 3
slot_glBlendEquationSeparatei: .quad lazy_glBlendEquationSeparatei
.p2align 3
slot_glBlendEquationSeparateiEXT: .quad lazy_glBlendEquationSeparateiEXT
.p2align 3
slot_glBlendEquationSeparateiOES: .quad lazy_glBlendEquationSeparateiOES
.p2align 3
slot_glBlendEquationi: .quad lazy_glBlendEquationi
.p2align 3
slot_glBlendEquationiEXT: .quad lazy_glBlendEquationiEXT
.p2align 3
slot_glBlendEquationiOES: .quad lazy_glBlendEquationiOES
.p2align 3
slot_glBlendFuncSeparatei: .quad lazy_glBlendFuncSeparatei
.p2align 3
slot_glBlendFuncSeparateiEXT: .quad lazy_glBlendFuncSeparateiEXT
.p2align 3
slot_glBlendFuncSeparateiOES: .quad lazy_glBlendFuncSeparateiOES
.p2align 3
slot_glBlendFunci: .quad lazy_glBlendFunci
.p2align 3
slot_glBlendFunciEXT: .quad lazy_glBlendFunciEXT
.p2align 3
slot_glBlendFunciOES: .quad lazy_glBlendFunciOES
.p2align 3
slot_glBlendParameteriNV: .quad lazy_glBlendParameteriNV
.p2align 3
slot_glBlitFramebufferANGLE: .quad lazy_glBlitFramebufferANGLE
.p2align 3
slot_glBlitFramebufferNV: .quad lazy_glBlitFramebufferNV
.p2align 3
slot_glBufferStorageEXT: .quad lazy_glBufferStorageEXT
.p2align 3
slot_glBufferStorageExternalEXT: .quad lazy_glBufferStorageExternalEXT
.p2align 3
slot_glBufferStorageMemEXT: .quad lazy_glBufferStorageMemEXT
.p2align 3
slot_glClearPixelLocalStorageuiEXT: .quad lazy_glClearPixelLocalStorageuiEXT
.p2align 3
slot_glClearTexImageEXT: .quad lazy_glClearTexImageEXT
.p2align 3
slot_glClearTexSubImageEXT: .quad lazy_glClearTexSubImageEXT
.p2align 3
slot_glClientWaitSyncAPPLE: .quad lazy_glClientWaitSyncAPPLE
.p2align 3
slot_glClipControlEXT: .quad lazy_glClipControlEXT
.p2align 3
slot_glColorMaski: .quad lazy_glColorMaski
.p2align 3
slot_glColorMaskiEXT: .quad lazy_glColorMaskiEXT
.p2align 3
slot_glColorMaskiOES: .quad lazy_glColorMaskiOES
.p2align 3
slot_glCompressedTexImage3DOES: .quad lazy_glCompressedTexImage3DOES
.p2align 3
slot_glCompressedTexSubImage3DOES: .quad lazy_glCompressedTexSubImage3DOES
.p2align 3
slot_glConservativeRasterParameteriNV: .quad lazy_glConservativeRasterParameteriNV
.p2align 3
slot_glCopyBufferSubDataNV: .quad lazy_glCopyBufferSubDataNV
.p2align 3
slot_glCopyImageSubData: .quad lazy_glCopyImageSubData
.p2align 3
slot_glCopyImageSubDataEXT: .quad lazy_glCopyImageSubDataEXT
.p2align 3
slot_glCopyImageSubDataOES: .quad lazy_glCopyImageSubDataOES
.p2align 3
slot_glCopyPathNV: .quad lazy_glCopyPathNV
.p2align 3
slot_glCopyTexSubImage3DOES: .quad lazy_glCopyTexSubImage3DOES
.p2align 3
slot_glCopyTextureLevelsAPPLE: .quad lazy_glCopyTextureLevelsAPPLE
.p2align 3
slot_glCoverFillPathInstancedNV: .quad lazy_glCoverFillPathInstancedNV
.p2align 3
slot_glCoverFillPathNV: .quad lazy_glCoverFillPathNV
.p2align 3
slot_glCoverStrokePathInstancedNV: .quad lazy_glCoverStrokePathInstancedNV
.p2align 3
slot_glCoverStrokePathNV: .quad lazy_glCoverStrokePathNV
.p2align 3
slot_glCoverageMaskNV: .quad lazy_glCoverageMaskNV
.p2align 3
slot_glCoverageModulationNV: .quad lazy_glCoverageModulationNV
.p2align 3
slot_glCoverageModulationTableNV: .quad lazy_glCoverageModulationTableNV
.p2align 3
slot_glCoverageOperationNV: .quad lazy_glCoverageOperationNV
.p2align 3
slot_glCreateMemoryObjectsEXT: .quad lazy_glCreateMemoryObjectsEXT
.p2align 3
slot_glCreatePerfQueryINTEL: .quad lazy_glCreatePerfQueryINTEL
.p2align 3
slot_glCreateShaderProgramv: .quad lazy_glCreateShaderProgramv
.p2align 3
slot_glCreateShaderProgramvEXT: .quad lazy_glCreateShaderProgramvEXT
.p2align 3
slot_glDebugMessageCallback: .quad lazy_glDebugMessageCallback
.p2align 3
slot_glDebugMessageCallbackKHR: .quad lazy_glDebugMessageCallbackKHR
.p2align 3
slot_glDebugMessageControl: .quad lazy_glDebugMessageControl
.p2align 3
slot_glDebugMessageControlKHR: .quad lazy_glDebugMessageControlKHR
.p2align 3
slot_glDebugMessageInsert: .quad lazy_glDebugMessageInsert
.p2align 3
slot_glDebugMessageInsertKHR: .quad lazy_glDebugMessageInsertKHR
.p2align 3
slot_glDeleteFencesNV: .quad lazy_glDeleteFencesNV
.p2align 3
slot_glDeleteMemoryObjectsEXT: .quad lazy_glDeleteMemoryObjectsEXT
.p2align 3
slot_glDeletePathsNV: .quad lazy_glDeletePathsNV
.p2align 3
slot_glDeletePerfMonitorsAMD: .quad lazy_glDeletePerfMonitorsAMD
.p2align 3
slot_glDeletePerfQueryINTEL: .quad lazy_glDeletePerfQueryINTEL
.p2align 3
slot_glDeleteProgramPipelines: .quad lazy_glDeleteProgramPipelines
.p2align 3
slot_glDeleteProgramPipelinesEXT: .quad lazy_glDeleteProgramPipelinesEXT
.p2align 3
slot_glDeleteQueriesEXT: .quad lazy_glDeleteQueriesEXT
.p2align 3
slot_glDeleteSemaphoresEXT: .quad lazy_glDeleteSemaphoresEXT
.p2align 3
slot_glDeleteSyncAPPLE: .quad lazy_glDeleteSyncAPPLE
.p2align 3
slot_glDeleteVertexArraysOES: .quad lazy_glDeleteVertexArraysOES
.p2align 3
slot_glDepthRangeArrayfvNV: .quad lazy_glDepthRangeArrayfvNV
.p2align 3
slot_glDepthRangeArrayfvOES: .quad lazy_glDepthRangeArrayfvOES
.p2align 3
slot_glDepthRangeIndexedfNV: .quad lazy_glDepthRangeIndexedfNV
.p2align 3
slot_glDepthRangeIndexedfOES: .quad lazy_glDepthRangeIndexedfOES
.p2align 3
slot_glDisableDriverControlQCOM: .quad lazy_glDisableDriverControlQCOM
.p2align 3
slot_glDisablei: .quad lazy_glDisablei
.p2align 3
slot_glDisableiEXT: .quad lazy_glDisableiEXT
.p2align 3
slot_glDisableiNV: .quad lazy_glDisableiNV
.p2align 3
slot_glDisableiOES: .quad lazy_glDisableiOES
.p2align 3
slot_glDiscardFramebufferEXT: .quad lazy_glDiscardFramebufferEXT
.p2align 3
slot_glDispatchCompute: .quad lazy_glDispatchCompute
.p2align 3
slot_glDispatchComputeIndirect: .quad lazy_glDispatchComputeIndirect
.p2align 3
slot_glDrawArraysIndirect: .quad lazy_glDrawArraysIndirect
.p2align 3
slot_glDrawArraysInstancedANGLE: .quad lazy_glDrawArraysInstancedANGLE
.p2align 3
slot_glDrawArraysInstancedBaseInstanceEXT: .quad lazy_glDrawArraysInstancedBaseInstanceEXT
.p2align 3
slot_glDrawArraysInstancedEXT: .quad lazy_glDrawArraysInstancedEXT
.p2align 3
slot_glDrawArraysInstancedNV: .quad lazy_glDrawArraysInstancedNV
.p2align 3
slot_glDrawBuffersEXT: .quad lazy_glDrawBuffersEXT
.p2align 3
slot_glDrawBuffersIndexedEXT: .quad lazy_glDrawBuffersIndexedEXT
.p2align 3
slot_glDrawBuffersNV: .quad lazy_glDrawBuffersNV
.p2align 3
slot_glDrawElementsBaseVertex: .quad lazy_glDrawElementsBaseVertex
.p2align 3
slot_glDrawElementsBaseVertexEXT: .quad lazy_glDrawElementsBaseVertexEXT
.p2align 3
slot_glDrawElementsBaseVertexOES: .quad lazy_glDrawElementsBaseVertexOES
.p2align 3
slot_glDrawElementsIndirect: .quad lazy_glDrawElementsIndirect
.p2align 3
slot_glDrawElementsInstancedANGLE: .quad lazy_glDrawElementsInstancedANGLE
.p2align 3
slot_glDrawElementsInstancedBaseInstanceEXT: .quad lazy_glDrawElementsInstancedBaseInstanceEXT
.p2align 3
slot_glDrawElementsInstancedBaseVertex: .quad lazy_glDrawElementsInstancedBaseVertex
.p2align 3
slot_glDrawElementsInstancedBaseVertexBaseInstanceEXT: .quad lazy_glDrawElementsInstancedBaseVertexBaseInstanceEXT
.p2align 3
slot_glDrawElementsInstancedBaseVertexEXT: .quad lazy_glDrawElementsInstancedBaseVertexEXT
.p2align 3
slot_glDrawElementsInstancedBaseVertexOES: .quad lazy_glDrawElementsInstancedBaseVertexOES
.p2align 3
slot_glDrawElementsInstancedEXT: .quad lazy_glDrawElementsInstancedEXT
.p2align 3
slot_glDrawElementsInstancedNV: .quad lazy_glDrawElementsInstancedNV
.p2align 3
slot_glDrawRangeElementsBaseVertex: .quad lazy_glDrawRangeElementsBaseVertex
.p2align 3
slot_glDrawRangeElementsBaseVertexEXT: .quad lazy_glDrawRangeElementsBaseVertexEXT
.p2align 3
slot_glDrawRangeElementsBaseVertexOES: .quad lazy_glDrawRangeElementsBaseVertexOES
.p2align 3
slot_glDrawTransformFeedbackEXT: .quad lazy_glDrawTransformFeedbackEXT
.p2align 3
slot_glDrawTransformFeedbackInstancedEXT: .quad lazy_glDrawTransformFeedbackInstancedEXT
.p2align 3
slot_glDrawVkImageNV: .quad lazy_glDrawVkImageNV
.p2align 3
slot_glEGLImageTargetRenderbufferStorageOES: .quad lazy_glEGLImageTargetRenderbufferStorageOES
.p2align 3
slot_glEGLImageTargetTexStorageEXT: .quad lazy_glEGLImageTargetTexStorageEXT
.p2align 3
slot_glEGLImageTargetTextureStorageEXT: .quad lazy_glEGLImageTargetTextureStorageEXT
.p2align 3
slot_glEnableDriverControlQCOM: .quad lazy_glEnableDriverControlQCOM
.p2align 3
slot_glEnablei: .quad lazy_glEnablei
.p2align 3
slot_glEnableiEXT: .quad lazy_glEnableiEXT
.p2align 3
slot_glEnableiNV: .quad lazy_glEnableiNV
.p2align 3
slot_glEnableiOES: .quad lazy_glEnableiOES
.p2align 3
slot_glEndConditionalRenderNV: .quad lazy_glEndConditionalRenderNV
.p2align 3
slot_glEndPerfMonitorAMD: .quad lazy_glEndPerfMonitorAMD
.p2align 3
slot_glEndPerfQueryINTEL: .quad lazy_glEndPerfQueryINTEL
.p2align 3
slot_glEndQueryEXT: .quad lazy_glEndQueryEXT
.p2align 3
slot_glEndTilingQCOM: .quad lazy_glEndTilingQCOM
.p2align 3
slot_glExtGetBufferPointervQCOM: .quad lazy_glExtGetBufferPointervQCOM
.p2align 3
slot_glExtGetBuffersQCOM: .quad lazy_glExtGetBuffersQCOM
.p2align 3
slot_glExtGetFramebuffersQCOM: .quad lazy_glExtGetFramebuffersQCOM
.p2align 3
slot_glExtGetProgramBinarySourceQCOM: .quad lazy_glExtGetProgramBinarySourceQCOM
.p2align 3
slot_glExtGetProgramsQCOM: .quad lazy_glExtGetProgramsQCOM
.p2align 3
slot_glExtGetRenderbuffersQCOM: .quad lazy_glExtGetRenderbuffersQCOM
.p2align 3
slot_glExtGetShadersQCOM: .quad lazy_glExtGetShadersQCOM
.p2align 3
slot_glExtGetTexLevelParameterivQCOM: .quad lazy_glExtGetTexLevelParameterivQCOM
.p2align 3
slot_glExtGetTexSubImageQCOM: .quad lazy_glExtGetTexSubImageQCOM
.p2align 3
slot_glExtGetTexturesQCOM: .quad lazy_glExtGetTexturesQCOM
.p2align 3
slot_glExtIsProgramBinaryQCOM: .quad lazy_glExtIsProgramBinaryQCOM
.p2align 3
slot_glExtTexObjectStateOverrideiQCOM: .quad lazy_glExtTexObjectStateOverrideiQCOM
.p2align 3
slot_glFenceSyncAPPLE: .quad lazy_glFenceSyncAPPLE
.p2align 3
slot_glFinishFenceNV: .quad lazy_glFinishFenceNV
.p2align 3
slot_glFlushMappedBufferRangeEXT: .quad lazy_glFlushMappedBufferRangeEXT
.p2align 3
slot_glFragmentCoverageColorNV: .quad lazy_glFragmentCoverageColorNV
.p2align 3
slot_glFramebufferFetchBarrierEXT: .quad lazy_glFramebufferFetchBarrierEXT
.p2align 3
slot_glFramebufferFetchBarrierQCOM: .quad lazy_glFramebufferFetchBarrierQCOM
.p2align 3
slot_glFramebufferFoveationConfigQCOM: .quad lazy_glFramebufferFoveationConfigQCOM
.p2align 3
slot_glFramebufferFoveationParametersQCOM: .quad lazy_glFramebufferFoveationParametersQCOM
.p2align 3
slot_glFramebufferParameteri: .quad lazy_glFramebufferParameteri
.p2align 3
slot_glFramebufferPixelLocalStorageSizeEXT: .quad lazy_glFramebufferPixelLocalStorageSizeEXT
.p2align 3
slot_glFramebufferSampleLocationsfvNV: .quad lazy_glFramebufferSampleLocationsfvNV
.p2align 3
slot_glFramebufferTexture: .quad lazy_glFramebufferTexture
.p2align 3
slot_glFramebufferTexture2DDownsampleIMG: .quad lazy_glFramebufferTexture2DDownsampleIMG
.p2align 3
slot_glFramebufferTexture2DMultisampleEXT: .quad lazy_glFramebufferTexture2DMultisampleEXT
.p2align 3
slot_glFramebufferTexture2DMultisampleIMG: .quad lazy_glFramebufferTexture2DMultisampleIMG
.p2align 3
slot_glFramebufferTexture3DOES: .quad lazy_glFramebufferTexture3DOES
.p2align 3
slot_glFramebufferTextureEXT: .quad lazy_glFramebufferTextureEXT
.p2align 3
slot_glFramebufferTextureLayerDownsampleIMG: .quad lazy_glFramebufferTextureLayerDownsampleIMG
.p2align 3
slot_glFramebufferTextureMultisampleMultiviewOVR: .quad lazy_glFramebufferTextureMultisampleMultiviewOVR
.p2align 3
slot_glFramebufferTextureMultiviewOVR: .quad lazy_glFramebufferTextureMultiviewOVR
.p2align 3
slot_glFramebufferTextureOES: .quad lazy_glFramebufferTextureOES
.p2align 3
slot_glGenFencesNV: .quad lazy_glGenFencesNV
.p2align 3
slot_glGenPathsNV: .quad lazy_glGenPathsNV
.p2align 3
slot_glGenPerfMonitorsAMD: .quad lazy_glGenPerfMonitorsAMD
.p2align 3
slot_glGenProgramPipelines: .quad lazy_glGenProgramPipelines
.p2align 3
slot_glGenProgramPipelinesEXT: .quad lazy_glGenProgramPipelinesEXT
.p2align 3
slot_glGenQueriesEXT: .quad lazy_glGenQueriesEXT
.p2align 3
slot_glGenSemaphoresEXT: .quad lazy_glGenSemaphoresEXT
.p2align 3
slot_glGenVertexArraysOES: .quad lazy_glGenVertexArraysOES
.p2align 3
slot_glGetBooleani_v: .quad lazy_glGetBooleani_v
.p2align 3
slot_glGetBufferPointervOES: .quad lazy_glGetBufferPointervOES
.p2align 3
slot_glGetCoverageModulationTableNV: .quad lazy_glGetCoverageModulationTableNV
.p2align 3
slot_glGetDebugMessageLog: .quad lazy_glGetDebugMessageLog
.p2align 3
slot_glGetDebugMessageLogKHR: .quad lazy_glGetDebugMessageLogKHR
.p2align 3
slot_glGetDriverControlStringQCOM: .quad lazy_glGetDriverControlStringQCOM
.p2align 3
slot_glGetDriverControlsQCOM: .quad lazy_glGetDriverControlsQCOM
.p2align 3
slot_glGetFenceivNV: .quad lazy_glGetFenceivNV
.p2align 3
slot_glGetFirstPerfQueryIdINTEL: .quad lazy_glGetFirstPerfQueryIdINTEL
.p2align 3
slot_glGetFloati_vNV: .quad lazy_glGetFloati_vNV
.p2align 3
slot_glGetFloati_vOES: .quad lazy_glGetFloati_vOES
.p2align 3
slot_glGetFragDataIndexEXT: .quad lazy_glGetFragDataIndexEXT
.p2align 3
slot_glGetFramebufferParameteriv: .quad lazy_glGetFramebufferParameteriv
.p2align 3
slot_glGetFramebufferPixelLocalStorageSizeEXT: .quad lazy_glGetFramebufferPixelLocalStorageSizeEXT
.p2align 3
slot_glGetGraphicsResetStatus: .quad lazy_glGetGraphicsResetStatus
.p2align 3
slot_glGetGraphicsResetStatusEXT: .quad lazy_glGetGraphicsResetStatusEXT
.p2align 3
slot_glGetGraphicsResetStatusKHR: .quad lazy_glGetGraphicsResetStatusKHR
.p2align 3
slot_glGetImageHandleNV: .quad lazy_glGetImageHandleNV
.p2align 3
slot_glGetInteger64vAPPLE: .quad lazy_glGetInteger64vAPPLE
.p2align 3
slot_glGetIntegeri_vEXT: .quad lazy_glGetIntegeri_vEXT
.p2align 3
slot_glGetInternalformatSampleivNV: .quad lazy_glGetInternalformatSampleivNV
.p2align 3
slot_glGetMemoryObjectParameterivEXT: .quad lazy_glGetMemoryObjectParameterivEXT
.p2align 3
slot_glGetMultisamplefv: .quad lazy_glGetMultisamplefv
.p2align 3
slot_glGetNextPerfQueryIdINTEL: .quad lazy_glGetNextPerfQueryIdINTEL
.p2align 3
slot_glGetObjectLabel: .quad lazy_glGetObjectLabel
.p2align 3
slot_glGetObjectLabelEXT: .quad lazy_glGetObjectLabelEXT
.p2align 3
slot_glGetObjectLabelKHR: .quad lazy_glGetObjectLabelKHR
.p2align 3
slot_glGetObjectPtrLabel: .quad lazy_glGetObjectPtrLabel
.p2align 3
slot_glGetObjectPtrLabelKHR: .quad lazy_glGetObjectPtrLabelKHR
.p2align 3
slot_glGetPathCommandsNV: .quad lazy_glGetPathCommandsNV
.p2align 3
slot_glGetPathCoordsNV: .quad lazy_glGetPathCoordsNV
.p2align 3
slot_glGetPathDashArrayNV: .quad lazy_glGetPathDashArrayNV
.p2align 3
slot_glGetPathLengthNV: .quad lazy_glGetPathLengthNV
.p2align 3
slot_glGetPathMetricRangeNV: .quad lazy_glGetPathMetricRangeNV
.p2align 3
slot_glGetPathMetricsNV: .quad lazy_glGetPathMetricsNV
.p2align 3
slot_glGetPathParameterfvNV: .quad lazy_glGetPathParameterfvNV
.p2align 3
slot_glGetPathParameterivNV: .quad lazy_glGetPathParameterivNV
.p2align 3
slot_glGetPathSpacingNV: .quad lazy_glGetPathSpacingNV
.p2align 3
slot_glGetPerfCounterInfoINTEL: .quad lazy_glGetPerfCounterInfoINTEL
.p2align 3
slot_glGetPerfMonitorCounterDataAMD: .quad lazy_glGetPerfMonitorCounterDataAMD
.p2align 3
slot_glGetPerfMonitorCounterInfoAMD: .quad lazy_glGetPerfMonitorCounterInfoAMD
.p2align 3
slot_glGetPerfMonitorCounterStringAMD: .quad lazy_glGetPerfMonitorCounterStringAMD
.p2align 3
slot_glGetPerfMonitorCountersAMD: .quad lazy_glGetPerfMonitorCountersAMD
.p2align 3
slot_glGetPerfMonitorGroupStringAMD: .quad lazy_glGetPerfMonitorGroupStringAMD
.p2align 3
slot_glGetPerfMonitorGroupsAMD: .quad lazy_glGetPerfMonitorGroupsAMD
.p2align 3
slot_glGetPerfQueryDataINTEL: .quad lazy_glGetPerfQueryDataINTEL
.p2align 3
slot_glGetPerfQueryIdByNameINTEL: .quad lazy_glGetPerfQueryIdByNameINTEL
.p2align 3
slot_glGetPerfQueryInfoINTEL: .quad lazy_glGetPerfQueryInfoINTEL
.p2align 3
slot_glGetPointerv: .quad lazy_glGetPointerv
.p2align 3
slot_glGetPointervKHR: .quad lazy_glGetPointervKHR
.p2align 3
slot_glGetProgramBinaryOES: .quad lazy_glGetProgramBinaryOES
.p2align 3
slot_glGetProgramInterfaceiv: .quad lazy_glGetProgramInterfaceiv
.p2align 3
slot_glGetProgramPipelineInfoLog: .quad lazy_glGetProgramPipelineInfoLog
.p2align 3
slot_glGetProgramPipelineInfoLogEXT: .quad lazy_glGetProgramPipelineInfoLogEXT
.p2align 3
slot_glGetProgramPipelineiv: .quad lazy_glGetProgramPipelineiv
.p2align 3
slot_glGetProgramPipelineivEXT: .quad lazy_glGetProgramPipelineivEXT
.p2align 3
slot_glGetProgramResourceIndex: .quad lazy_glGetProgramResourceIndex
.p2align 3
slot_glGetProgramResourceLocation: .quad lazy_glGetProgramResourceLocation
.p2align 3
slot_glGetProgramResourceLocationIndexEXT: .quad lazy_glGetProgramResourceLocationIndexEXT
.p2align 3
slot_glGetProgramResourceName: .quad lazy_glGetProgramResourceName
.p2align 3
slot_glGetProgramResourcefvNV: .quad lazy_glGetProgramResourcefvNV
.p2align 3
slot_glGetProgramResourceiv: .quad lazy_glGetProgramResourceiv
.p2align 3
slot_glGetQueryObjecti64vEXT: .quad lazy_glGetQueryObjecti64vEXT
.p2align 3
slot_glGetQueryObjectivEXT: .quad lazy_glGetQueryObjectivEXT
.p2align 3
slot_glGetQueryObjectui64vEXT: .quad lazy_glGetQueryObjectui64vEXT
.p2align 3
slot_glGetQueryObjectuivEXT: .quad lazy_glGetQueryObjectuivEXT
.p2align 3
slot_glGetQueryivEXT: .quad lazy_glGetQueryivEXT
.p2align 3
slot_glGetSamplerParameterIiv: .quad lazy_glGetSamplerParameterIiv
.p2align 3
slot_glGetSamplerParameterIivEXT: .quad lazy_glGetSamplerParameterIivEXT
.p2align 3
slot_glGetSamplerParameterIivOES: .quad lazy_glGetSamplerParameterIivOES
.p2align 3
slot_glGetSamplerParameterIuiv: .quad lazy_glGetSamplerParameterIuiv
.p2align 3
slot_glGetSamplerParameterIuivEXT: .quad lazy_glGetSamplerParameterIuivEXT
.p2align 3
slot_glGetSamplerParameterIuivOES: .quad lazy_glGetSamplerParameterIuivOES
.p2align 3
slot_glGetSemaphoreParameterui64vEXT: .quad lazy_glGetSemaphoreParameterui64vEXT
.p2align 3
slot_glGetStringi: .quad lazy_glGetStringi
.p2align 3
slot_glGetSyncivAPPLE: .quad lazy_glGetSyncivAPPLE
.p2align 3
slot_glGetTexLevelParameterfv: .quad lazy_glGetTexLevelParameterfv
.p2align 3
slot_glGetTexLevelParameteriv: .quad lazy_glGetTexLevelParameteriv
.p2align 3
slot_glGetTexParameterIiv: .quad lazy_glGetTexParameterIiv
.p2align 3
slot_glGetTexParameterIivEXT: .quad lazy_glGetTexParameterIivEXT
.p2align 3
slot_glGetTexParameterIivOES: .quad lazy_glGetTexParameterIivOES
.p2align 3
slot_glGetTexParameterIuiv: .quad lazy_glGetTexParameterIuiv
.p2align 3
slot_glGetTexParameterIuivEXT: .quad lazy_glGetTexParameterIuivEXT
.p2align 3
slot_glGetTexParameterIuivOES: .quad lazy_glGetTexParameterIuivOES
.p2align 3
slot_glGetTextureHandleIMG: .quad lazy_glGetTextureHandleIMG
.p2align 3
slot_glGetTextureHandleNV: .quad lazy_glGetTextureHandleNV
.p2align 3
slot_glGetTextureSamplerHandleIMG: .quad lazy_glGetTextureSamplerHandleIMG
.p2align 3
slot_glGetTextureSamplerHandleNV: .quad lazy_glGetTextureSamplerHandleNV
.p2align 3
slot_glGetTranslatedShaderSourceANGLE: .quad lazy_glGetTranslatedShaderSourceANGLE
.p2align 3
slot_glGetUniformi64vNV: .quad lazy_glGetUniformi64vNV
.p2align 3
slot_glGetUnsignedBytei_vEXT: .quad lazy_glGetUnsignedBytei_vEXT
.p2align 3
slot_glGetUnsignedBytevEXT: .quad lazy_glGetUnsignedBytevEXT
.p2align 3
slot_glGetVkProcAddrNV: .quad lazy_glGetVkProcAddrNV
.p2align 3
slot_glGetnUniformfv: .quad lazy_glGetnUniformfv
.p2align 3
slot_glGetnUniformfvEXT: .quad lazy_glGetnUniformfvEXT
.p2align 3
slot_glGetnUniformfvKHR: .quad lazy_glGetnUniformfvKHR
.p2align 3
slot_glGetnUniformiv: .quad lazy_glGetnUniformiv
.p2align 3
slot_glGetnUniformivEXT: .quad lazy_glGetnUniformivEXT
.p2align 3
slot_glGetnUniformivKHR: .quad lazy_glGetnUniformivKHR
.p2align 3
slot_glGetnUniformuiv: .quad lazy_glGetnUniformuiv
.p2align 3
slot_glGetnUniformuivKHR: .quad lazy_glGetnUniformuivKHR
.p2align 3
slot_glImportMemoryFdEXT: .quad lazy_glImportMemoryFdEXT
.p2align 3
slot_glImportMemoryWin32HandleEXT: .quad lazy_glImportMemoryWin32HandleEXT
.p2align 3
slot_glImportMemoryWin32NameEXT: .quad lazy_glImportMemoryWin32NameEXT
.p2align 3
slot_glImportSemaphoreFdEXT: .quad lazy_glImportSemaphoreFdEXT
.p2align 3
slot_glImportSemaphoreWin32HandleEXT: .quad lazy_glImportSemaphoreWin32HandleEXT
.p2align 3
slot_glImportSemaphoreWin32NameEXT: .quad lazy_glImportSemaphoreWin32NameEXT
.p2align 3
slot_glInsertEventMarkerEXT: .quad lazy_glInsertEventMarkerEXT
.p2align 3
slot_glInterpolatePathsNV: .quad lazy_glInterpolatePathsNV
.p2align 3
slot_glIsEnabledi: .quad lazy_glIsEnabledi
.p2align 3
slot_glIsEnablediEXT: .quad lazy_glIsEnablediEXT
.p2align 3
slot_glIsEnablediNV: .quad lazy_glIsEnablediNV
.p2align 3
slot_glIsEnablediOES: .quad lazy_glIsEnablediOES
.p2align 3
slot_glIsFenceNV: .quad lazy_glIsFenceNV
.p2align 3
slot_glIsImageHandleResidentNV: .quad lazy_glIsImageHandleResidentNV
.p2align 3
slot_glIsMemoryObjectEXT: .quad lazy_glIsMemoryObjectEXT
.p2align 3
slot_glIsPathNV: .quad lazy_glIsPathNV
.p2align 3
slot_glIsPointInFillPathNV: .quad lazy_glIsPointInFillPathNV
.p2align 3
slot_glIsPointInStrokePathNV: .quad lazy_glIsPointInStrokePathNV
.p2align 3
slot_glIsProgramPipeline: .quad lazy_glIsProgramPipeline
.p2align 3
slot_glIsProgramPipelineEXT: .quad lazy_glIsProgramPipelineEXT
.p2align 3
slot_glIsQueryEXT: .quad lazy_glIsQueryEXT
.p2align 3
slot_glIsSemaphoreEXT: .quad lazy_glIsSemaphoreEXT
.p2align 3
slot_glIsSyncAPPLE: .quad lazy_glIsSyncAPPLE
.p2align 3
slot_glIsTextureHandleResidentNV: .quad lazy_glIsTextureHandleResidentNV
.p2align 3
slot_glIsVertexArrayOES: .quad lazy_glIsVertexArrayOES
.p2align 3
slot_glLabelObjectEXT: .quad lazy_glLabelObjectEXT
.p2align 3
slot_glMakeImageHandleNonResidentNV: .quad lazy_glMakeImageHandleNonResidentNV
.p2align 3
slot_glMakeImageHandleResidentNV: .quad lazy_glMakeImageHandleResidentNV
.p2align 3
slot_glMakeTextureHandleNonResidentNV: .quad lazy_glMakeTextureHandleNonResidentNV
.p2align 3
slot_glMakeTextureHandleResidentNV: .quad lazy_glMakeTextureHandleResidentNV
.p2align 3
slot_glMapBufferOES: .quad lazy_glMapBufferOES
.p2align 3
slot_glMapBufferRange: .quad lazy_glMapBufferRange
.p2align 3
slot_glMapBufferRangeEXT: .quad lazy_glMapBufferRangeEXT
.p2align 3
slot_glMatrixFrustumEXT: .quad lazy_glMatrixFrustumEXT
.p2align 3
slot_glMatrixLoad3x2fNV: .quad lazy_glMatrixLoad3x2fNV
.p2align 3
slot_glMatrixLoad3x3fNV: .quad lazy_glMatrixLoad3x3fNV
.p2align 3
slot_glMatrixLoadIdentityEXT: .quad lazy_glMatrixLoadIdentityEXT
.p2align 3
slot_glMatrixLoadTranspose3x3fNV: .quad lazy_glMatrixLoadTranspose3x3fNV
.p2align 3
slot_glMatrixLoadTransposedEXT: .quad lazy_glMatrixLoadTransposedEXT
.p2align 3
slot_glMatrixLoadTransposefEXT: .quad lazy_glMatrixLoadTransposefEXT
.p2align 3
slot_glMatrixLoaddEXT: .quad lazy_glMatrixLoaddEXT
.p2align 3
slot_glMatrixLoadfEXT: .quad lazy_glMatrixLoadfEXT
.p2align 3
slot_glMatrixMult3x2fNV: .quad lazy_glMatrixMult3x2fNV
.p2align 3
slot_glMatrixMult3x3fNV: .quad lazy_glMatrixMult3x3fNV
.p2align 3
slot_glMatrixMultTranspose3x3fNV: .quad lazy_glMatrixMultTranspose3x3fNV
.p2align 3
slot_glMatrixMultTransposedEXT: .quad lazy_glMatrixMultTransposedEXT
.p2align 3
slot_glMatrixMultTransposefEXT: .quad lazy_glMatrixMultTransposefEXT
.p2align 3
slot_glMatrixMultdEXT: .quad lazy_glMatrixMultdEXT
.p2align 3
slot_glMatrixMultfEXT: .quad lazy_glMatrixMultfEXT
.p2align 3
slot_glMatrixOrthoEXT: .quad lazy_glMatrixOrthoEXT
.p2align 3
slot_glMatrixPopEXT: .quad lazy_glMatrixPopEXT
.p2align 3
slot_glMatrixPushEXT: .quad lazy_glMatrixPushEXT
.p2align 3
slot_glMatrixRotatedEXT: .quad lazy_glMatrixRotatedEXT
.p2align 3
slot_glMatrixRotatefEXT: .quad lazy_glMatrixRotatefEXT
.p2align 3
slot_glMatrixScaledEXT: .quad lazy_glMatrixScaledEXT
.p2align 3
slot_glMatrixScalefEXT: .quad lazy_glMatrixScalefEXT
.p2align 3
slot_glMatrixTranslatedEXT: .quad lazy_glMatrixTranslatedEXT
.p2align 3
slot_glMatrixTranslatefEXT: .quad lazy_glMatrixTranslatefEXT
.p2align 3
slot_glMaxShaderCompilerThreadsKHR: .quad lazy_glMaxShaderCompilerThreadsKHR
.p2align 3
slot_glMemoryBarrier: .quad lazy_glMemoryBarrier
.p2align 3
slot_glMemoryBarrierByRegion: .quad lazy_glMemoryBarrierByRegion
.p2align 3
slot_glMemoryObjectParameterivEXT: .quad lazy_glMemoryObjectParameterivEXT
.p2align 3
slot_glMinSampleShading: .quad lazy_glMinSampleShading
.p2align 3
slot_glMinSampleShadingOES: .quad lazy_glMinSampleShadingOES
.p2align 3
slot_glMultiDrawArraysEXT: .quad lazy_glMultiDrawArraysEXT
.p2align 3
slot_glMultiDrawArraysIndirectEXT: .quad lazy_glMultiDrawArraysIndirectEXT
.p2align 3
slot_glMultiDrawElementsBaseVertexEXT: .quad lazy_glMultiDrawElementsBaseVertexEXT
.p2align 3
slot_glMultiDrawElementsEXT: .quad lazy_glMultiDrawElementsEXT
.p2align 3
slot_glMultiDrawElementsIndirectEXT: .quad lazy_glMultiDrawElementsIndirectEXT
.p2align 3
slot_glNamedBufferStorageExternalEXT: .quad lazy_glNamedBufferStorageExternalEXT
.p2align 3
slot_glNamedBufferStorageMemEXT: .quad lazy_glNamedBufferStorageMemEXT
.p2align 3
slot_glNamedFramebufferSampleLocationsfvNV: .quad lazy_glNamedFramebufferSampleLocationsfvNV
.p2align 3
slot_glObjectLabel: .quad lazy_glObjectLabel
.p2align 3
slot_glObjectLabelKHR: .quad lazy_glObjectLabelKHR
.p2align 3
slot_glObjectPtrLabel: .quad lazy_glObjectPtrLabel
.p2align 3
slot_glObjectPtrLabelKHR: .quad lazy_glObjectPtrLabelKHR
.p2align 3
slot_glPatchParameteri: .quad lazy_glPatchParameteri
.p2align 3
slot_glPatchParameteriEXT: .quad lazy_glPatchParameteriEXT
.p2align 3
slot_glPatchParameteriOES: .quad lazy_glPatchParameteriOES
.p2align 3
slot_glPathCommandsNV: .quad lazy_glPathCommandsNV
.p2align 3
slot_glPathCoordsNV: .quad lazy_glPathCoordsNV
.p2align 3
slot_glPathCoverDepthFuncNV: .quad lazy_glPathCoverDepthFuncNV
.p2align 3
slot_glPathDashArrayNV: .quad lazy_glPathDashArrayNV
.p2align 3
slot_glPathGlyphIndexArrayNV: .quad lazy_glPathGlyphIndexArrayNV
.p2align 3
slot_glPathGlyphIndexRangeNV: .quad lazy_glPathGlyphIndexRangeNV
.p2align 3
slot_glPathGlyphRangeNV: .quad lazy_glPathGlyphRangeNV
.p2align 3
slot_glPathGlyphsNV: .quad lazy_glPathGlyphsNV
.p2align 3
slot_glPathMemoryGlyphIndexArrayNV: .quad lazy_glPathMemoryGlyphIndexArrayNV
.p2align 3
slot_glPathParameterfNV: .quad lazy_glPathParameterfNV
.p2align 3
slot_glPathParameterfvNV: .quad lazy_glPathParameterfvNV
.p2align 3
slot_glPathParameteriNV: .quad lazy_glPathParameteriNV
.p2align 3
slot_glPathParameterivNV: .quad lazy_glPathParameterivNV
.p2align 3
slot_glPathStencilDepthOffsetNV: .quad lazy_glPathStencilDepthOffsetNV
.p2align 3
slot_glPathStencilFuncNV: .quad lazy_glPathStencilFuncNV
.p2align 3
slot_glPathStringNV: .quad lazy_glPathStringNV
.p2align 3
slot_glPathSubCommandsNV: .quad lazy_glPathSubCommandsNV
.p2align 3
slot_glPathSubCoordsNV: .quad lazy_glPathSubCoordsNV
.p2align 3
slot_glPointAlongPathNV: .quad lazy_glPointAlongPathNV
.p2align 3
slot_glPolygonModeNV: .quad lazy_glPolygonModeNV
.p2align 3
slot_glPolygonOffsetClampEXT: .quad lazy_glPolygonOffsetClampEXT
.p2align 3
slot_glPopDebugGroup: .quad lazy_glPopDebugGroup
.p2align 3
slot_glPopDebugGroupKHR: .quad lazy_glPopDebugGroupKHR
.p2align 3
slot_glPopGroupMarkerEXT: .quad lazy_glPopGroupMarkerEXT
.p2align 3
slot_glPrimitiveBoundingBox: .quad lazy_glPrimitiveBoundingBox
.p2align 3
slot_glPrimitiveBoundingBoxEXT: .quad lazy_glPrimitiveBoundingBoxEXT
.p2align 3
slot_glPrimitiveBoundingBoxOES: .quad lazy_glPrimitiveBoundingBoxOES
.p2align 3
slot_glProgramBinaryOES: .quad lazy_glProgramBinaryOES
.p2align 3
slot_glProgramParameteriEXT: .quad lazy_glProgramParameteriEXT
.p2align 3
slot_glProgramPathFragmentInputGenNV: .quad lazy_glProgramPathFragmentInputGenNV
.p2align 3
slot_glProgramUniform1f: .quad lazy_glProgramUniform1f
.p2align 3
slot_glProgramUniform1fEXT: .quad lazy_glProgramUniform1fEXT
.p2align 3
slot_glProgramUniform1fv: .quad lazy_glProgramUniform1fv
.p2align 3
slot_glProgramUniform1fvEXT: .quad lazy_glProgramUniform1fvEXT
.p2align 3
slot_glProgramUniform1i: .quad lazy_glProgramUniform1i
.p2align 3
slot_glProgramUniform1i64NV: .quad lazy_glProgramUniform1i64NV
.p2align 3
slot_glProgramUniform1i64vNV: .quad lazy_glProgramUniform1i64vNV
.p2align 3
slot_glProgramUniform1iEXT: .quad lazy_glProgramUniform1iEXT
.p2align 3
slot_glProgramUniform1iv: .quad lazy_glProgramUniform1iv
.p2align 3
slot_glProgramUniform1ivEXT: .quad lazy_glProgramUniform1ivEXT
.p2align 3
slot_glProgramUniform1ui: .quad lazy_glProgramUniform1ui
.p2align 3
slot_glProgramUniform1ui64NV: .quad lazy_glProgramUniform1ui64NV
.p2align 3
slot_glProgramUniform1ui64vNV: .quad lazy_glProgramUniform1ui64vNV
.p2align 3
slot_glProgramUniform1uiEXT: .quad lazy_glProgramUniform1uiEXT
.p2align 3
slot_glProgramUniform1uiv: .quad lazy_glProgramUniform1uiv
.p2align 3
slot_glProgramUniform1uivEXT: .quad lazy_glProgramUniform1uivEXT
.p2align 3
slot_glProgramUniform2f: .quad lazy_glProgramUniform2f
.p2align 3
slot_glProgramUniform2fEXT: .quad lazy_glProgramUniform2fEXT
.p2align 3
slot_glProgramUniform2fv: .quad lazy_glProgramUniform2fv
.p2align 3
slot_glProgramUniform2fvEXT: .quad lazy_glProgramUniform2fvEXT
.p2align 3
slot_glProgramUniform2i: .quad lazy_glProgramUniform2i
.p2align 3
slot_glProgramUniform2i64NV: .quad lazy_glProgramUniform2i64NV
.p2align 3
slot_glProgramUniform2i64vNV: .quad lazy_glProgramUniform2i64vNV
.p2align 3
slot_glProgramUniform2iEXT: .quad lazy_glProgramUniform2iEXT
.p2align 3
slot_glProgramUniform2iv: .quad lazy_glProgramUniform2iv
.p2align 3
slot_glProgramUniform2ivEXT: .quad lazy_glProgramUniform2ivEXT
.p2align 3
slot_glProgramUniform2ui: .quad lazy_glProgramUniform2ui
.p2align 3
slot_glProgramUniform2ui64NV: .quad lazy_glProgramUniform2ui64NV
.p2align 3
slot_glProgramUniform2ui64vNV: .quad lazy_glProgramUniform2ui64vNV
.p2align 3
slot_glProgramUniform2uiEXT: .quad lazy_glProgramUniform2uiEXT
.p2align 3
slot_glProgramUniform2uiv: .quad lazy_glProgramUniform2uiv
.p2align 3
slot_glProgramUniform2uivEXT: .quad lazy_glProgramUniform2uivEXT
.p2align 3
slot_glProgramUniform3f: .quad lazy_glProgramUniform3f
.p2align 3
slot_glProgramUniform3fEXT: .quad lazy_glProgramUniform3fEXT
.p2align 3
slot_glProgramUniform3fv: .quad lazy_glProgramUniform3fv
.p2align 3
slot_glProgramUniform3fvEXT: .quad lazy_glProgramUniform3fvEXT
.p2align 3
slot_glProgramUniform3i: .quad lazy_glProgramUniform3i
.p2align 3
slot_glProgramUniform3i64NV: .quad lazy_glProgramUniform3i64NV
.p2align 3
slot_glProgramUniform3i64vNV: .quad lazy_glProgramUniform3i64vNV
.p2align 3
slot_glProgramUniform3iEXT: .quad lazy_glProgramUniform3iEXT
.p2align 3
slot_glProgramUniform3iv: .quad lazy_glProgramUniform3iv
.p2align 3
slot_glProgramUniform3ivEXT: .quad lazy_glProgramUniform3ivEXT
.p2align 3
slot_glProgramUniform3ui: .quad lazy_glProgramUniform3ui
.p2align 3
slot_glProgramUniform3ui64NV: .quad lazy_glProgramUniform3ui64NV
.p2align 3
slot_glProgramUniform3ui64vNV: .quad lazy_glProgramUniform3ui64vNV
.p2align 3
slot_glProgramUniform3uiEXT: .quad lazy_glProgramUniform3uiEXT
.p2align 3
slot_glProgramUniform3uiv: .quad lazy_glProgramUniform3uiv
.p2align 3
slot_glProgramUniform3uivEXT: .quad lazy_glProgramUniform3uivEXT
.p2align 3
slot_glProgramUniform4f: .quad lazy_glProgramUniform4f
.p2align 3
slot_glProgramUniform4fEXT: .quad lazy_glProgramUniform4fEXT
.p2align 3
slot_glProgramUniform4fv: .quad lazy_glProgramUniform4fv
.p2align 3
slot_glProgramUniform4fvEXT: .quad lazy_glProgramUniform4fvEXT
.p2align 3
slot_glProgramUniform4i: .quad lazy_glProgramUniform4i
.p2align 3
slot_glProgramUniform4i64NV: .quad lazy_glProgramUniform4i64NV
.p2align 3
slot_glProgramUniform4i64vNV: .quad lazy_glProgramUniform4i64vNV
.p2align 3
slot_glProgramUniform4iEXT: .quad lazy_glProgramUniform4iEXT
.p2align 3
slot_glProgramUniform4iv: .quad lazy_glProgramUniform4iv
.p2align 3
slot_glProgramUniform4ivEXT: .quad lazy_glProgramUniform4ivEXT
.p2align 3
slot_glProgramUniform4ui: .quad lazy_glProgramUniform4ui
.p2align 3
slot_glProgramUniform4ui64NV: .quad lazy_glProgramUniform4ui64NV
.p2align 3
slot_glProgramUniform4ui64vNV: .quad lazy_glProgramUniform4ui64vNV
.p2align 3
slot_glProgramUniform4uiEXT: .quad lazy_glProgramUniform4uiEXT
.p2align 3
slot_glProgramUniform4uiv: .quad lazy_glProgramUniform4uiv
.p2align 3
slot_glProgramUniform4uivEXT: .quad lazy_glProgramUniform4uivEXT
.p2align 3
slot_glProgramUniformHandleui64IMG: .quad lazy_glProgramUniformHandleui64IMG
.p2align 3
slot_glProgramUniformHandleui64NV: .quad lazy_glProgramUniformHandleui64NV
.p2align 3
slot_glProgramUniformHandleui64vIMG: .quad lazy_glProgramUniformHandleui64vIMG
.p2align 3
slot_glProgramUniformHandleui64vNV: .quad lazy_glProgramUniformHandleui64vNV
.p2align 3
slot_glProgramUniformMatrix2fv: .quad lazy_glProgramUniformMatrix2fv
.p2align 3
slot_glProgramUniformMatrix2fvEXT: .quad lazy_glProgramUniformMatrix2fvEXT
.p2align 3
slot_glProgramUniformMatrix2x3fv: .quad lazy_glProgramUniformMatrix2x3fv
.p2align 3
slot_glProgramUniformMatrix2x3fvEXT: .quad lazy_glProgramUniformMatrix2x3fvEXT
.p2align 3
slot_glProgramUniformMatrix2x4fv: .quad lazy_glProgramUniformMatrix2x4fv
.p2align 3
slot_glProgramUniformMatrix2x4fvEXT: .quad lazy_glProgramUniformMatrix2x4fvEXT
.p2align 3
slot_glProgramUniformMatrix3fv: .quad lazy_glProgramUniformMatrix3fv
.p2align 3
slot_glProgramUniformMatrix3fvEXT: .quad lazy_glProgramUniformMatrix3fvEXT
.p2align 3
slot_glProgramUniformMatrix3x2fv: .quad lazy_glProgramUniformMatrix3x2fv
.p2align 3
slot_glProgramUniformMatrix3x2fvEXT: .quad lazy_glProgramUniformMatrix3x2fvEXT
.p2align 3
slot_glProgramUniformMatrix3x4fv: .quad lazy_glProgramUniformMatrix3x4fv
.p2align 3
slot_glProgramUniformMatrix3x4fvEXT: .quad lazy_glProgramUniformMatrix3x4fvEXT
.p2align 3
slot_glProgramUniformMatrix4fv: .quad lazy_glProgramUniformMatrix4fv
.p2align 3
slot_glProgramUniformMatrix4fvEXT: .quad lazy_glProgramUniformMatrix4fvEXT
.p2align 3
slot_glProgramUniformMatrix4x2fv: .quad lazy_glProgramUniformMatrix4x2fv
.p2align 3
slot_glProgramUniformMatrix4x2fvEXT: .quad lazy_glProgramUniformMatrix4x2fvEXT
.p2align 3
slot_glProgramUniformMatrix4x3fv: .quad lazy_glProgramUniformMatrix4x3fv
.p2align 3
slot_glProgramUniformMatrix4x3fvEXT: .quad lazy_glProgramUniformMatrix4x3fvEXT
.p2align 3
slot_glPushDebugGroup: .quad lazy_glPushDebugGroup
.p2align 3
slot_glPushDebugGroupKHR: .quad lazy_glPushDebugGroupKHR
.p2align 3
slot_glPushGroupMarkerEXT: .quad lazy_glPushGroupMarkerEXT
.p2align 3
slot_glQueryCounterEXT: .quad lazy_glQueryCounterEXT
.p2align 3
slot_glRasterSamplesEXT: .quad lazy_glRasterSamplesEXT
.p2align 3
slot_glReadBufferIndexedEXT: .quad lazy_glReadBufferIndexedEXT
.p2align 3
slot_glReadBufferNV: .quad lazy_glReadBufferNV
.p2align 3
slot_glReadnPixels: .quad lazy_glReadnPixels
.p2align 3
slot_glReadnPixelsEXT: .quad lazy_glReadnPixelsEXT
.p2align 3
slot_glReadnPixelsKHR: .quad lazy_glReadnPixelsKHR
.p2align 3
slot_glReleaseKeyedMutexWin32EXT: .quad lazy_glReleaseKeyedMutexWin32EXT
.p2align 3
slot_glRenderbufferStorageMultisampleANGLE: .quad lazy_glRenderbufferStorageMultisampleANGLE
.p2align 3
slot_glRenderbufferStorageMultisampleAPPLE: .quad lazy_glRenderbufferStorageMultisampleAPPLE
.p2align 3
slot_glRenderbufferStorageMultisampleEXT: .quad lazy_glRenderbufferStorageMultisampleEXT
.p2align 3
slot_glRenderbufferStorageMultisampleIMG: .quad lazy_glRenderbufferStorageMultisampleIMG
.p2align 3
slot_glRenderbufferStorageMultisampleNV: .quad lazy_glRenderbufferStorageMultisampleNV
.p2align 3
slot_glResolveDepthValuesNV: .quad lazy_glResolveDepthValuesNV
.p2align 3
slot_glResolveMultisampleFramebufferAPPLE: .quad lazy_glResolveMultisampleFramebufferAPPLE
.p2align 3
slot_glSampleMaski: .quad lazy_glSampleMaski
.p2align 3
slot_glSamplerParameterIiv: .quad lazy_glSamplerParameterIiv
.p2align 3
slot_glSamplerParameterIivEXT: .quad lazy_glSamplerParameterIivEXT
.p2align 3
slot_glSamplerParameterIivOES: .quad lazy_glSamplerParameterIivOES
.p2align 3
slot_glSamplerParameterIuiv: .quad lazy_glSamplerParameterIuiv
.p2align 3
slot_glSamplerParameterIuivEXT: .quad lazy_glSamplerParameterIuivEXT
.p2align 3
slot_glSamplerParameterIuivOES: .quad lazy_glSamplerParameterIuivOES
.p2align 3
slot_glScissorArrayvNV: .quad lazy_glScissorArrayvNV
.p2align 3
slot_glScissorArrayvOES: .quad lazy_glScissorArrayvOES
.p2align 3
slot_glScissorIndexedNV: .quad lazy_glScissorIndexedNV
.p2align 3
slot_glScissorIndexedOES: .quad lazy_glScissorIndexedOES
.p2align 3
slot_glScissorIndexedvNV: .quad lazy_glScissorIndexedvNV
.p2align 3
slot_glScissorIndexedvOES: .quad lazy_glScissorIndexedvOES
.p2align 3
slot_glSelectPerfMonitorCountersAMD: .quad lazy_glSelectPerfMonitorCountersAMD
.p2align 3
slot_glSemaphoreParameterui64vEXT: .quad lazy_glSemaphoreParameterui64vEXT
.p2align 3
slot_glSetFenceNV: .quad lazy_glSetFenceNV
.p2align 3
slot_glSignalSemaphoreEXT: .quad lazy_glSignalSemaphoreEXT
.p2align 3
slot_glSignalVkFenceNV: .quad lazy_glSignalVkFenceNV
.p2align 3
slot_glSignalVkSemaphoreNV: .quad lazy_glSignalVkSemaphoreNV
.p2align 3
slot_glStartTilingQCOM: .quad lazy_glStartTilingQCOM
.p2align 3
slot_glStencilFillPathInstancedNV: .quad lazy_glStencilFillPathInstancedNV
.p2align 3
slot_glStencilFillPathNV: .quad lazy_glStencilFillPathNV
.p2align 3
slot_glStencilStrokePathInstancedNV: .quad lazy_glStencilStrokePathInstancedNV
.p2align 3
slot_glStencilStrokePathNV: .quad lazy_glStencilStrokePathNV
.p2align 3
slot_glStencilThenCoverFillPathInstancedNV: .quad lazy_glStencilThenCoverFillPathInstancedNV
.p2align 3
slot_glStencilThenCoverFillPathNV: .quad lazy_glStencilThenCoverFillPathNV
.p2align 3
slot_glStencilThenCoverStrokePathInstancedNV: .quad lazy_glStencilThenCoverStrokePathInstancedNV
.p2align 3
slot_glStencilThenCoverStrokePathNV: .quad lazy_glStencilThenCoverStrokePathNV
.p2align 3
slot_glSubpixelPrecisionBiasNV: .quad lazy_glSubpixelPrecisionBiasNV
.p2align 3
slot_glTestFenceNV: .quad lazy_glTestFenceNV
.p2align 3
slot_glTexBuffer: .quad lazy_glTexBuffer
.p2align 3
slot_glTexBufferEXT: .quad lazy_glTexBufferEXT
.p2align 3
slot_glTexBufferOES: .quad lazy_glTexBufferOES
.p2align 3
slot_glTexBufferRange: .quad lazy_glTexBufferRange
.p2align 3
slot_glTexBufferRangeEXT: .quad lazy_glTexBufferRangeEXT
.p2align 3
slot_glTexBufferRangeOES: .quad lazy_glTexBufferRangeOES
.p2align 3
slot_glTexImage3DOES: .quad lazy_glTexImage3DOES
.p2align 3
slot_glTexPageCommitmentEXT: .quad lazy_glTexPageCommitmentEXT
.p2align 3
slot_glTexParameterIiv: .quad lazy_glTexParameterIiv
.p2align 3
slot_glTexParameterIivEXT: .quad lazy_glTexParameterIivEXT
.p2align 3
slot_glTexParameterIivOES: .quad lazy_glTexParameterIivOES
.p2align 3
slot_glTexParameterIuiv: .quad lazy_glTexParameterIuiv
.p2align 3
slot_glTexParameterIuivEXT: .quad lazy_glTexParameterIuivEXT
.p2align 3
slot_glTexParameterIuivOES: .quad lazy_glTexParameterIuivOES
.p2align 3
slot_glTexStorage1DEXT: .quad lazy_glTexStorage1DEXT
.p2align 3
slot_glTexStorage2DEXT: .quad lazy_glTexStorage2DEXT
.p2align 3
slot_glTexStorage2DMultisample: .quad lazy_glTexStorage2DMultisample
.p2align 3
slot_glTexStorage3DEXT: .quad lazy_glTexStorage3DEXT
.p2align 3
slot_glTexStorage3DMultisample: .quad lazy_glTexStorage3DMultisample
.p2align 3
slot_glTexStorage3DMultisampleOES: .quad lazy_glTexStorage3DMultisampleOES
.p2align 3
slot_glTexStorageMem2DEXT: .quad lazy_glTexStorageMem2DEXT
.p2align 3
slot_glTexStorageMem2DMultisampleEXT: .quad lazy_glTexStorageMem2DMultisampleEXT
.p2align 3
slot_glTexStorageMem3DEXT: .quad lazy_glTexStorageMem3DEXT
.p2align 3
slot_glTexStorageMem3DMultisampleEXT: .quad lazy_glTexStorageMem3DMultisampleEXT
.p2align 3
slot_glTexSubImage3DOES: .quad lazy_glTexSubImage3DOES
.p2align 3
slot_glTextureFoveationParametersQCOM: .quad lazy_glTextureFoveationParametersQCOM
.p2align 3
slot_glTextureStorage1DEXT: .quad lazy_glTextureStorage1DEXT
.p2align 3
slot_glTextureStorage2DEXT: .quad lazy_glTextureStorage2DEXT
.p2align 3
slot_glTextureStorage3DEXT: .quad lazy_glTextureStorage3DEXT
.p2align 3
slot_glTextureStorageMem2DEXT: .quad lazy_glTextureStorageMem2DEXT
.p2align 3
slot_glTextureStorageMem2DMultisampleEXT: .quad lazy_glTextureStorageMem2DMultisampleEXT
.p2align 3
slot_glTextureStorageMem3DEXT: .quad lazy_glTextureStorageMem3DEXT
.p2align 3
slot_glTextureStorageMem3DMultisampleEXT: .quad lazy_glTextureStorageMem3DMultisampleEXT
.p2align 3
slot_glTextureViewEXT: .quad lazy_glTextureViewEXT
.p2align 3
slot_glTextureViewOES: .quad lazy_glTextureViewOES
.p2align 3
slot_glTransformPathNV: .quad lazy_glTransformPathNV
.p2align 3
slot_glUniform1i64NV: .quad lazy_glUniform1i64NV
.p2align 3
slot_glUniform1i64vNV: .quad lazy_glUniform1i64vNV
.p2align 3
slot_glUniform1ui64NV: .quad lazy_glUniform1ui64NV
.p2align 3
slot_glUniform1ui64vNV: .quad lazy_glUniform1ui64vNV
.p2align 3
slot_glUniform2i64NV: .quad lazy_glUniform2i64NV
.p2align 3
slot_glUniform2i64vNV: .quad lazy_glUniform2i64vNV
.p2align 3
slot_glUniform2ui64NV: .quad lazy_glUniform2ui64NV
.p2align 3
slot_glUniform2ui64vNV: .quad lazy_glUniform2ui64vNV
.p2align 3
slot_glUniform3i64NV: .quad lazy_glUniform3i64NV
.p2align 3
slot_glUniform3i64vNV: .quad lazy_glUniform3i64vNV
.p2align 3
slot_glUniform3ui64NV: .quad lazy_glUniform3ui64NV
.p2align 3
slot_glUniform3ui64vNV: .quad lazy_glUniform3ui64vNV
.p2align 3
slot_glUniform4i64NV: .quad lazy_glUniform4i64NV
.p2align 3
slot_glUniform4i64vNV: .quad lazy_glUniform4i64vNV
.p2align 3
slot_glUniform4ui64NV: .quad lazy_glUniform4ui64NV
.p2align 3
slot_glUniform4ui64vNV: .quad lazy_glUniform4ui64vNV
.p2align 3
slot_glUniformHandleui64IMG: .quad lazy_glUniformHandleui64IMG
.p2align 3
slot_glUniformHandleui64NV: .quad lazy_glUniformHandleui64NV
.p2align 3
slot_glUniformHandleui64vIMG: .quad lazy_glUniformHandleui64vIMG
.p2align 3
slot_glUniformHandleui64vNV: .quad lazy_glUniformHandleui64vNV
.p2align 3
slot_glUniformMatrix2x3fvNV: .quad lazy_glUniformMatrix2x3fvNV
.p2align 3
slot_glUniformMatrix2x4fvNV: .quad lazy_glUniformMatrix2x4fvNV
.p2align 3
slot_glUniformMatrix3x2fvNV: .quad lazy_glUniformMatrix3x2fvNV
.p2align 3
slot_glUniformMatrix3x4fvNV: .quad lazy_glUniformMatrix3x4fvNV
.p2align 3
slot_glUniformMatrix4x2fvNV: .quad lazy_glUniformMatrix4x2fvNV
.p2align 3
slot_glUniformMatrix4x3fvNV: .quad lazy_glUniformMatrix4x3fvNV
.p2align 3
slot_glUnmapBufferOES: .quad lazy_glUnmapBufferOES
.p2align 3
slot_glUseProgramStages: .quad lazy_glUseProgramStages
.p2align 3
slot_glUseProgramStagesEXT: .quad lazy_glUseProgramStagesEXT
.p2align 3
slot_glValidateProgramPipeline: .quad lazy_glValidateProgramPipeline
.p2align 3
slot_glValidateProgramPipelineEXT: .quad lazy_glValidateProgramPipelineEXT
.p2align 3
slot_glVertexAttribBinding: .quad lazy_glVertexAttribBinding
.p2align 3
slot_glVertexAttribDivisorANGLE: .quad lazy_glVertexAttribDivisorANGLE
.p2align 3
slot_glVertexAttribDivisorEXT: .quad lazy_glVertexAttribDivisorEXT
.p2align 3
slot_glVertexAttribDivisorNV: .quad lazy_glVertexAttribDivisorNV
.p2align 3
slot_glVertexAttribFormat: .quad lazy_glVertexAttribFormat
.p2align 3
slot_glVertexAttribIFormat: .quad lazy_glVertexAttribIFormat
.p2align 3
slot_glVertexBindingDivisor: .quad lazy_glVertexBindingDivisor
.p2align 3
slot_glViewportArrayvNV: .quad lazy_glViewportArrayvNV
.p2align 3
slot_glViewportArrayvOES: .quad lazy_glViewportArrayvOES
.p2align 3
slot_glViewportIndexedfNV: .quad lazy_glViewportIndexedfNV
.p2align 3
slot_glViewportIndexedfOES: .quad lazy_glViewportIndexedfOES
.p2align 3
slot_glViewportIndexedfvNV: .quad lazy_glViewportIndexedfvNV
.p2align 3
slot_glViewportIndexedfvOES: .quad lazy_glViewportIndexedfvOES
.p2align 3
slot_glViewportPositionWScaleNV: .quad lazy_glViewportPositionWScaleNV
.p2align 3
slot_glViewportSwizzleNV: .quad lazy_glViewportSwizzleNV
.p2align 3
slot_glWaitSemaphoreEXT: .quad lazy_glWaitSemaphoreEXT
.p2align 3
slot_glWaitSyncAPPLE: .quad lazy_glWaitSyncAPPLE
.p2align 3
slot_glWaitVkSemaphoreNV: .quad lazy_glWaitVkSemaphoreNV
.p2align 3
slot_glWeightPathsNV: .quad lazy_glWeightPathsNV
.p2align 3
slot_glWindowRectanglesEXT: .quad lazy_glWindowRectanglesEXT
.section .rodata
str_glAcquireKeyedMutexWin32EXT: .asciz "glAcquireKeyedMutexWin32EXT"
str_glActiveShaderProgram: .asciz "glActiveShaderProgram"
str_glActiveShaderProgramEXT: .asciz "glActiveShaderProgramEXT"
str_glAlphaFuncQCOM: .asciz "glAlphaFuncQCOM"
str_glApplyFramebufferAttachmentCMAAINTEL: .asciz "glApplyFramebufferAttachmentCMAAINTEL"
str_glBeginConditionalRenderNV: .asciz "glBeginConditionalRenderNV"
str_glBeginPerfMonitorAMD: .asciz "glBeginPerfMonitorAMD"
str_glBeginPerfQueryINTEL: .asciz "glBeginPerfQueryINTEL"
str_glBeginQueryEXT: .asciz "glBeginQueryEXT"
str_glBindFragDataLocationEXT: .asciz "glBindFragDataLocationEXT"
str_glBindFragDataLocationIndexedEXT: .asciz "glBindFragDataLocationIndexedEXT"
str_glBindImageTexture: .asciz "glBindImageTexture"
str_glBindProgramPipeline: .asciz "glBindProgramPipeline"
str_glBindProgramPipelineEXT: .asciz "glBindProgramPipelineEXT"
str_glBindVertexArrayOES: .asciz "glBindVertexArrayOES"
str_glBindVertexBuffer: .asciz "glBindVertexBuffer"
str_glBlendBarrier: .asciz "glBlendBarrier"
str_glBlendBarrierKHR: .asciz "glBlendBarrierKHR"
str_glBlendBarrierNV: .asciz "glBlendBarrierNV"
str_glBlendEquationSeparatei: .asciz "glBlendEquationSeparatei"
str_glBlendEquationSeparateiEXT: .asciz "glBlendEquationSeparateiEXT"
str_glBlendEquationSeparateiOES: .asciz "glBlendEquationSeparateiOES"
str_glBlendEquationi: .asciz "glBlendEquationi"
str_glBlendEquationiEXT: .asciz "glBlendEquationiEXT"
str_glBlendEquationiOES: .asciz "glBlendEquationiOES"
str_glBlendFuncSeparatei: .asciz "glBlendFuncSeparatei"
str_glBlendFuncSeparateiEXT: .asciz "glBlendFuncSeparateiEXT"
str_glBlendFuncSeparateiOES: .asciz "glBlendFuncSeparateiOES"
str_glBlendFunci: .asciz "glBlendFunci"
str_glBlendFunciEXT: .asciz "glBlendFunciEXT"
str_glBlendFunciOES: .asciz "glBlendFunciOES"
str_glBlendParameteriNV: .asciz "glBlendParameteriNV"
str_glBlitFramebufferANGLE: .asciz "glBlitFramebufferANGLE"
str_glBlitFramebufferNV: .asciz "glBlitFramebufferNV"
str_glBufferStorageEXT: .asciz "glBufferStorageEXT"
str_glBufferStorageExternalEXT: .asciz "glBufferStorageExternalEXT"
str_glBufferStorageMemEXT: .asciz "glBufferStorageMemEXT"
str_glClearPixelLocalStorageuiEXT: .asciz "glClearPixelLocalStorageuiEXT"
str_glClearTexImageEXT: .asciz "glClearTexImageEXT"
str_glClearTexSubImageEXT: .asciz "glClearTexSubImageEXT"
str_glClientWaitSyncAPPLE: .asciz "glClientWaitSyncAPPLE"
str_glClipControlEXT: .asciz "glClipControlEXT"
str_glColorMaski: .asciz "glColorMaski"
str_glColorMaskiEXT: .asciz "glColorMaskiEXT"
str_glColorMaskiOES: .asciz "glColorMaskiOES"
str_glCompressedTexImage3DOES: .asciz "glCompressedTexImage3DOES"
str_glCompressedTexSubImage3DOES: .asciz "glCompressedTexSubImage3DOES"
str_glConservativeRasterParameteriNV: .asciz "glConservativeRasterParameteriNV"
str_glCopyBufferSubDataNV: .asciz "glCopyBufferSubDataNV"
str_glCopyImageSubData: .asciz "glCopyImageSubData"
str_glCopyImageSubDataEXT: .asciz "glCopyImageSubDataEXT"
str_glCopyImageSubDataOES: .asciz "glCopyImageSubDataOES"
str_glCopyPathNV: .asciz "glCopyPathNV"
str_glCopyTexSubImage3DOES: .asciz "glCopyTexSubImage3DOES"
str_glCopyTextureLevelsAPPLE: .asciz "glCopyTextureLevelsAPPLE"
str_glCoverFillPathInstancedNV: .asciz "glCoverFillPathInstancedNV"
str_glCoverFillPathNV: .asciz "glCoverFillPathNV"
str_glCoverStrokePathInstancedNV: .asciz "glCoverStrokePathInstancedNV"
str_glCoverStrokePathNV: .asciz "glCoverStrokePathNV"
str_glCoverageMaskNV: .asciz "glCoverageMaskNV"
str_glCoverageModulationNV: .asciz "glCoverageModulationNV"
str_glCoverageModulationTableNV: .asciz "glCoverageModulationTableNV"
str_glCoverageOperationNV: .asciz "glCoverageOperationNV"
str_glCreateMemoryObjectsEXT: .asciz "glCreateMemoryObjectsEXT"
str_glCreatePerfQueryINTEL: .asciz "glCreatePerfQueryINTEL"
str_glCreateShaderProgramv: .asciz "glCreateShaderProgramv"
str_glCreateShaderProgramvEXT: .asciz "glCreateShaderProgramvEXT"
str_glDebugMessageCallback: .asciz "glDebugMessageCallback"
str_glDebugMessageCallbackKHR: .asciz "glDebugMessageCallbackKHR"
str_glDebugMessageControl: .asciz "glDebugMessageControl"
str_glDebugMessageControlKHR: .asciz "glDebugMessageControlKHR"
str_glDebugMessageInsert: .asciz "glDebugMessageInsert"
str_glDebugMessageInsertKHR: .asciz "glDebugMessageInsertKHR"
str_glDeleteFencesNV: .asciz "glDeleteFencesNV"
str_glDeleteMemoryObjectsEXT: .asciz "glDeleteMemoryObjectsEXT"
str_glDeletePathsNV: .asciz "glDeletePathsNV"
str_glDeletePerfMonitorsAMD: .asciz "glDeletePerfMonitorsAMD"
str_glDeletePerfQueryINTEL: .asciz "glDeletePerfQueryINTEL"
str_glDeleteProgramPipelines: .asciz "glDeleteProgramPipelines"
str_glDeleteProgramPipelinesEXT: .asciz "glDeleteProgramPipelinesEXT"
str_glDeleteQueriesEXT: .asciz "glDeleteQueriesEXT"
str_glDeleteSemaphoresEXT: .asciz "glDeleteSemaphoresEXT"
str_glDeleteSyncAPPLE: .asciz "glDeleteSyncAPPLE"
str_glDeleteVertexArraysOES: .asciz "glDeleteVertexArraysOES"
str_glDepthRangeArrayfvNV: .asciz "glDepthRangeArrayfvNV"
str_glDepthRangeArrayfvOES: .asciz "glDepthRangeArrayfvOES"
str_glDepthRangeIndexedfNV: .asciz "glDepthRangeIndexedfNV"
str_glDepthRangeIndexedfOES: .asciz "glDepthRangeIndexedfOES"
str_glDisableDriverControlQCOM: .asciz "glDisableDriverControlQCOM"
str_glDisablei: .asciz "glDisablei"
str_glDisableiEXT: .asciz "glDisableiEXT"
str_glDisableiNV: .asciz "glDisableiNV"
str_glDisableiOES: .asciz "glDisableiOES"
str_glDiscardFramebufferEXT: .asciz "glDiscardFramebufferEXT"
str_glDispatchCompute: .asciz "glDispatchCompute"
str_glDispatchComputeIndirect: .asciz "glDispatchComputeIndirect"
str_glDrawArraysIndirect: .asciz "glDrawArraysIndirect"
str_glDrawArraysInstancedANGLE: .asciz "glDrawArraysInstancedANGLE"
str_glDrawArraysInstancedBaseInstanceEXT: .asciz "glDrawArraysInstancedBaseInstanceEXT"
str_glDrawArraysInstancedEXT: .asciz "glDrawArraysInstancedEXT"
str_glDrawArraysInstancedNV: .asciz "glDrawArraysInstancedNV"
str_glDrawBuffersEXT: .asciz "glDrawBuffersEXT"
str_glDrawBuffersIndexedEXT: .asciz "glDrawBuffersIndexedEXT"
str_glDrawBuffersNV: .asciz "glDrawBuffersNV"
str_glDrawElementsBaseVertex: .asciz "glDrawElementsBaseVertex"
str_glDrawElementsBaseVertexEXT: .asciz "glDrawElementsBaseVertexEXT"
str_glDrawElementsBaseVertexOES: .asciz "glDrawElementsBaseVertexOES"
str_glDrawElementsIndirect: .asciz "glDrawElementsIndirect"
str_glDrawElementsInstancedANGLE: .asciz "glDrawElementsInstancedANGLE"
str_glDrawElementsInstancedBaseInstanceEXT: .asciz "glDrawElementsInstancedBaseInstanceEXT"
str_glDrawElementsInstancedBaseVertex: .asciz "glDrawElementsInstancedBaseVertex"
str_glDrawElementsInstancedBaseVertexBaseInstanceEXT: .asciz "glDrawElementsInstancedBaseVertexBaseInstanceEXT"
str_glDrawElementsInstancedBaseVertexEXT: .asciz "glDrawElementsInstancedBaseVertexEXT"
str_glDrawElementsInstancedBaseVertexOES: .asciz "glDrawElementsInstancedBaseVertexOES"
str_glDrawElementsInstancedEXT: .asciz "glDrawElementsInstancedEXT"
str_glDrawElementsInstancedNV: .asciz "glDrawElementsInstancedNV"
str_glDrawRangeElementsBaseVertex: .asciz "glDrawRangeElementsBaseVertex"
str_glDrawRangeElementsBaseVertexEXT: .asciz "glDrawRangeElementsBaseVertexEXT"
str_glDrawRangeElementsBaseVertexOES: .asciz "glDrawRangeElementsBaseVertexOES"
str_glDrawTransformFeedbackEXT: .asciz "glDrawTransformFeedbackEXT"
str_glDrawTransformFeedbackInstancedEXT: .asciz "glDrawTransformFeedbackInstancedEXT"
str_glDrawVkImageNV: .asciz "glDrawVkImageNV"
str_glEGLImageTargetRenderbufferStorageOES: .asciz "glEGLImageTargetRenderbufferStorageOES"
str_glEGLImageTargetTexStorageEXT: .asciz "glEGLImageTargetTexStorageEXT"
str_glEGLImageTargetTextureStorageEXT: .asciz "glEGLImageTargetTextureStorageEXT"
str_glEnableDriverControlQCOM: .asciz "glEnableDriverControlQCOM"
str_glEnablei: .asciz "glEnablei"
str_glEnableiEXT: .asciz "glEnableiEXT"
str_glEnableiNV: .asciz "glEnableiNV"
str_glEnableiOES: .asciz "glEnableiOES"
str_glEndConditionalRenderNV: .asciz "glEndConditionalRenderNV"
str_glEndPerfMonitorAMD: .asciz "glEndPerfMonitorAMD"
str_glEndPerfQueryINTEL: .asciz "glEndPerfQueryINTEL"
str_glEndQueryEXT: .asciz "glEndQueryEXT"
str_glEndTilingQCOM: .asciz "glEndTilingQCOM"
str_glExtGetBufferPointervQCOM: .asciz "glExtGetBufferPointervQCOM"
str_glExtGetBuffersQCOM: .asciz "glExtGetBuffersQCOM"
str_glExtGetFramebuffersQCOM: .asciz "glExtGetFramebuffersQCOM"
str_glExtGetProgramBinarySourceQCOM: .asciz "glExtGetProgramBinarySourceQCOM"
str_glExtGetProgramsQCOM: .asciz "glExtGetProgramsQCOM"
str_glExtGetRenderbuffersQCOM: .asciz "glExtGetRenderbuffersQCOM"
str_glExtGetShadersQCOM: .asciz "glExtGetShadersQCOM"
str_glExtGetTexLevelParameterivQCOM: .asciz "glExtGetTexLevelParameterivQCOM"
str_glExtGetTexSubImageQCOM: .asciz "glExtGetTexSubImageQCOM"
str_glExtGetTexturesQCOM: .asciz "glExtGetTexturesQCOM"
str_glExtIsProgramBinaryQCOM: .asciz "glExtIsProgramBinaryQCOM"
str_glExtTexObjectStateOverrideiQCOM: .asciz "glExtTexObjectStateOverrideiQCOM"
str_glFenceSyncAPPLE: .asciz "glFenceSyncAPPLE"
str_glFinishFenceNV: .asciz "glFinishFenceNV"
str_glFlushMappedBufferRangeEXT: .asciz "glFlushMappedBufferRangeEXT"
str_glFragmentCoverageColorNV: .asciz "glFragmentCoverageColorNV"
str_glFramebufferFetchBarrierEXT: .asciz "glFramebufferFetchBarrierEXT"
str_glFramebufferFetchBarrierQCOM: .asciz "glFramebufferFetchBarrierQCOM"
str_glFramebufferFoveationConfigQCOM: .asciz "glFramebufferFoveationConfigQCOM"
str_glFramebufferFoveationParametersQCOM: .asciz "glFramebufferFoveationParametersQCOM"
str_glFramebufferParameteri: .asciz "glFramebufferParameteri"
str_glFramebufferPixelLocalStorageSizeEXT: .asciz "glFramebufferPixelLocalStorageSizeEXT"
str_glFramebufferSampleLocationsfvNV: .asciz "glFramebufferSampleLocationsfvNV"
str_glFramebufferTexture: .asciz "glFramebufferTexture"
str_glFramebufferTexture2DDownsampleIMG: .asciz "glFramebufferTexture2DDownsampleIMG"
str_glFramebufferTexture2DMultisampleEXT: .asciz "glFramebufferTexture2DMultisampleEXT"
str_glFramebufferTexture2DMultisampleIMG: .asciz "glFramebufferTexture2DMultisampleIMG"
str_glFramebufferTexture3DOES: .asciz "glFramebufferTexture3DOES"
str_glFramebufferTextureEXT: .asciz "glFramebufferTextureEXT"
str_glFramebufferTextureLayerDownsampleIMG: .asciz "glFramebufferTextureLayerDownsampleIMG"
str_glFramebufferTextureMultisampleMultiviewOVR: .asciz "glFramebufferTextureMultisampleMultiviewOVR"
str_glFramebufferTextureMultiviewOVR: .asciz "glFramebufferTextureMultiviewOVR"
str_glFramebufferTextureOES: .asciz "glFramebufferTextureOES"
str_glGenFencesNV: .asciz "glGenFencesNV"
str_glGenPathsNV: .asciz "glGenPathsNV"
str_glGenPerfMonitorsAMD: .asciz "glGenPerfMonitorsAMD"
str_glGenProgramPipelines: .asciz "glGenProgramPipelines"
str_glGenProgramPipelinesEXT: .asciz "glGenProgramPipelinesEXT"
str_glGenQueriesEXT: .asciz "glGenQueriesEXT"
str_glGenSemaphoresEXT: .asciz "glGenSemaphoresEXT"
str_glGenVertexArraysOES: .asciz "glGenVertexArraysOES"
str_glGetBooleani_v: .asciz "glGetBooleani_v"
str_glGetBufferPointervOES: .asciz "glGetBufferPointervOES"
str_glGetCoverageModulationTableNV: .asciz "glGetCoverageModulationTableNV"
str_glGetDebugMessageLog: .asciz "glGetDebugMessageLog"
str_glGetDebugMessageLogKHR: .asciz "glGetDebugMessageLogKHR"
str_glGetDriverControlStringQCOM: .asciz "glGetDriverControlStringQCOM"
str_glGetDriverControlsQCOM: .asciz "glGetDriverControlsQCOM"
str_glGetFenceivNV: .asciz "glGetFenceivNV"
str_glGetFirstPerfQueryIdINTEL: .asciz "glGetFirstPerfQueryIdINTEL"
str_glGetFloati_vNV: .asciz "glGetFloati_vNV"
str_glGetFloati_vOES: .asciz "glGetFloati_vOES"
str_glGetFragDataIndexEXT: .asciz "glGetFragDataIndexEXT"
str_glGetFramebufferParameteriv: .asciz "glGetFramebufferParameteriv"
str_glGetFramebufferPixelLocalStorageSizeEXT: .asciz "glGetFramebufferPixelLocalStorageSizeEXT"
str_glGetGraphicsResetStatus: .asciz "glGetGraphicsResetStatus"
str_glGetGraphicsResetStatusEXT: .asciz "glGetGraphicsResetStatusEXT"
str_glGetGraphicsResetStatusKHR: .asciz "glGetGraphicsResetStatusKHR"
str_glGetImageHandleNV: .asciz "glGetImageHandleNV"
str_glGetInteger64vAPPLE: .asciz "glGetInteger64vAPPLE"
str_glGetIntegeri_vEXT: .asciz "glGetIntegeri_vEXT"
str_glGetInternalformatSampleivNV: .asciz "glGetInternalformatSampleivNV"
str_glGetMemoryObjectParameterivEXT: .asciz "glGetMemoryObjectParameterivEXT"
str_glGetMultisamplefv: .asciz "glGetMultisamplefv"
str_glGetNextPerfQueryIdINTEL: .asciz "glGetNextPerfQueryIdINTEL"
str_glGetObjectLabel: .asciz "glGetObjectLabel"
str_glGetObjectLabelEXT: .asciz "glGetObjectLabelEXT"
str_glGetObjectLabelKHR: .asciz "glGetObjectLabelKHR"
str_glGetObjectPtrLabel: .asciz "glGetObjectPtrLabel"
str_glGetObjectPtrLabelKHR: .asciz "glGetObjectPtrLabelKHR"
str_glGetPathCommandsNV: .asciz "glGetPathCommandsNV"
str_glGetPathCoordsNV: .asciz "glGetPathCoordsNV"
str_glGetPathDashArrayNV: .asciz "glGetPathDashArrayNV"
str_glGetPathLengthNV: .asciz "glGetPathLengthNV"
str_glGetPathMetricRangeNV: .asciz "glGetPathMetricRangeNV"
str_glGetPathMetricsNV: .asciz "glGetPathMetricsNV"
str_glGetPathParameterfvNV: .asciz "glGetPathParameterfvNV"
str_glGetPathParameterivNV: .asciz "glGetPathParameterivNV"
str_glGetPathSpacingNV: .asciz "glGetPathSpacingNV"
str_glGetPerfCounterInfoINTEL: .asciz "glGetPerfCounterInfoINTEL"
str_glGetPerfMonitorCounterDataAMD: .asciz "glGetPerfMonitorCounterDataAMD"
str_glGetPerfMonitorCounterInfoAMD: .asciz "glGetPerfMonitorCounterInfoAMD"
str_glGetPerfMonitorCounterStringAMD: .asciz "glGetPerfMonitorCounterStringAMD"
str_glGetPerfMonitorCountersAMD: .asciz "glGetPerfMonitorCountersAMD"
str_glGetPerfMonitorGroupStringAMD: .asciz "glGetPerfMonitorGroupStringAMD"
str_glGetPerfMonitorGroupsAMD: .asciz "glGetPerfMonitorGroupsAMD"
str_glGetPerfQueryDataINTEL: .asciz "glGetPerfQueryDataINTEL"
str_glGetPerfQueryIdByNameINTEL: .asciz "glGetPerfQueryIdByNameINTEL"
str_glGetPerfQueryInfoINTEL: .asciz "glGetPerfQueryInfoINTEL"
str_glGetPointerv: .asciz "glGetPointerv"
str_glGetPointervKHR: .asciz "glGetPointervKHR"
str_glGetProgramBinaryOES: .asciz "glGetProgramBinaryOES"
str_glGetProgramInterfaceiv: .asciz "glGetProgramInterfaceiv"
str_glGetProgramPipelineInfoLog: .asciz "glGetProgramPipelineInfoLog"
str_glGetProgramPipelineInfoLogEXT: .asciz "glGetProgramPipelineInfoLogEXT"
str_glGetProgramPipelineiv: .asciz "glGetProgramPipelineiv"
str_glGetProgramPipelineivEXT: .asciz "glGetProgramPipelineivEXT"
str_glGetProgramResourceIndex: .asciz "glGetProgramResourceIndex"
str_glGetProgramResourceLocation: .asciz "glGetProgramResourceLocation"
str_glGetProgramResourceLocationIndexEXT: .asciz "glGetProgramResourceLocationIndexEXT"
str_glGetProgramResourceName: .asciz "glGetProgramResourceName"
str_glGetProgramResourcefvNV: .asciz "glGetProgramResourcefvNV"
str_glGetProgramResourceiv: .asciz "glGetProgramResourceiv"
str_glGetQueryObjecti64vEXT: .asciz "glGetQueryObjecti64vEXT"
str_glGetQueryObjectivEXT: .asciz "glGetQueryObjectivEXT"
str_glGetQueryObjectui64vEXT: .asciz "glGetQueryObjectui64vEXT"
str_glGetQueryObjectuivEXT: .asciz "glGetQueryObjectuivEXT"
str_glGetQueryivEXT: .asciz "glGetQueryivEXT"
str_glGetSamplerParameterIiv: .asciz "glGetSamplerParameterIiv"
str_glGetSamplerParameterIivEXT: .asciz "glGetSamplerParameterIivEXT"
str_glGetSamplerParameterIivOES: .asciz "glGetSamplerParameterIivOES"
str_glGetSamplerParameterIuiv: .asciz "glGetSamplerParameterIuiv"
str_glGetSamplerParameterIuivEXT: .asciz "glGetSamplerParameterIuivEXT"
str_glGetSamplerParameterIuivOES: .asciz "glGetSamplerParameterIuivOES"
str_glGetSemaphoreParameterui64vEXT: .asciz "glGetSemaphoreParameterui64vEXT"
str_glGetStringi: .asciz "glGetStringi"
str_glGetSyncivAPPLE: .asciz "glGetSyncivAPPLE"
str_glGetTexLevelParameterfv: .asciz "glGetTexLevelParameterfv"
str_glGetTexLevelParameteriv: .asciz "glGetTexLevelParameteriv"
str_glGetTexParameterIiv: .asciz "glGetTexParameterIiv"
str_glGetTexParameterIivEXT: .asciz "glGetTexParameterIivEXT"
str_glGetTexParameterIivOES: .asciz "glGetTexParameterIivOES"
str_glGetTexParameterIuiv: .asciz "glGetTexParameterIuiv"
str_glGetTexParameterIuivEXT: .asciz "glGetTexParameterIuivEXT"
str_glGetTexParameterIuivOES: .asciz "glGetTexParameterIuivOES"
str_glGetTextureHandleIMG: .asciz "glGetTextureHandleIMG"
str_glGetTextureHandleNV: .asciz "glGetTextureHandleNV"
str_glGetTextureSamplerHandleIMG: .asciz "glGetTextureSamplerHandleIMG"
str_glGetTextureSamplerHandleNV: .asciz "glGetTextureSamplerHandleNV"
str_glGetTranslatedShaderSourceANGLE: .asciz "glGetTranslatedShaderSourceANGLE"
str_glGetUniformi64vNV: .asciz "glGetUniformi64vNV"
str_glGetUnsignedBytei_vEXT: .asciz "glGetUnsignedBytei_vEXT"
str_glGetUnsignedBytevEXT: .asciz "glGetUnsignedBytevEXT"
str_glGetVkProcAddrNV: .asciz "glGetVkProcAddrNV"
str_glGetnUniformfv: .asciz "glGetnUniformfv"
str_glGetnUniformfvEXT: .asciz "glGetnUniformfvEXT"
str_glGetnUniformfvKHR: .asciz "glGetnUniformfvKHR"
str_glGetnUniformiv: .asciz "glGetnUniformiv"
str_glGetnUniformivEXT: .asciz "glGetnUniformivEXT"
str_glGetnUniformivKHR: .asciz "glGetnUniformivKHR"
str_glGetnUniformuiv: .asciz "glGetnUniformuiv"
str_glGetnUniformuivKHR: .asciz "glGetnUniformuivKHR"
str_glImportMemoryFdEXT: .asciz "glImportMemoryFdEXT"
str_glImportMemoryWin32HandleEXT: .asciz "glImportMemoryWin32HandleEXT"
str_glImportMemoryWin32NameEXT: .asciz "glImportMemoryWin32NameEXT"
str_glImportSemaphoreFdEXT: .asciz "glImportSemaphoreFdEXT"
str_glImportSemaphoreWin32HandleEXT: .asciz "glImportSemaphoreWin32HandleEXT"
str_glImportSemaphoreWin32NameEXT: .asciz "glImportSemaphoreWin32NameEXT"
str_glInsertEventMarkerEXT: .asciz "glInsertEventMarkerEXT"
str_glInterpolatePathsNV: .asciz "glInterpolatePathsNV"
str_glIsEnabledi: .asciz "glIsEnabledi"
str_glIsEnablediEXT: .asciz "glIsEnablediEXT"
str_glIsEnablediNV: .asciz "glIsEnablediNV"
str_glIsEnablediOES: .asciz "glIsEnablediOES"
str_glIsFenceNV: .asciz "glIsFenceNV"
str_glIsImageHandleResidentNV: .asciz "glIsImageHandleResidentNV"
str_glIsMemoryObjectEXT: .asciz "glIsMemoryObjectEXT"
str_glIsPathNV: .asciz "glIsPathNV"
str_glIsPointInFillPathNV: .asciz "glIsPointInFillPathNV"
str_glIsPointInStrokePathNV: .asciz "glIsPointInStrokePathNV"
str_glIsProgramPipeline: .asciz "glIsProgramPipeline"
str_glIsProgramPipelineEXT: .asciz "glIsProgramPipelineEXT"
str_glIsQueryEXT: .asciz "glIsQueryEXT"
str_glIsSemaphoreEXT: .asciz "glIsSemaphoreEXT"
str_glIsSyncAPPLE: .asciz "glIsSyncAPPLE"
str_glIsTextureHandleResidentNV: .asciz "glIsTextureHandleResidentNV"
str_glIsVertexArrayOES: .asciz "glIsVertexArrayOES"
str_glLabelObjectEXT: .asciz "glLabelObjectEXT"
str_glMakeImageHandleNonResidentNV: .asciz "glMakeImageHandleNonResidentNV"
str_glMakeImageHandleResidentNV: .asciz "glMakeImageHandleResidentNV"
str_glMakeTextureHandleNonResidentNV: .asciz "glMakeTextureHandleNonResidentNV"
str_glMakeTextureHandleResidentNV: .asciz "glMakeTextureHandleResidentNV"
str_glMapBufferOES: .asciz "glMapBufferOES"
str_glMapBufferRange: .asciz "glMapBufferRange"
str_glMapBufferRangeEXT: .asciz "glMapBufferRangeEXT"
str_glMatrixFrustumEXT: .asciz "glMatrixFrustumEXT"
str_glMatrixLoad3x2fNV: .asciz "glMatrixLoad3x2fNV"
str_glMatrixLoad3x3fNV: .asciz "glMatrixLoad3x3fNV"
str_glMatrixLoadIdentityEXT: .asciz "glMatrixLoadIdentityEXT"
str_glMatrixLoadTranspose3x3fNV: .asciz "glMatrixLoadTranspose3x3fNV"
str_glMatrixLoadTransposedEXT: .asciz "glMatrixLoadTransposedEXT"
str_glMatrixLoadTransposefEXT: .asciz "glMatrixLoadTransposefEXT"
str_glMatrixLoaddEXT: .asciz "glMatrixLoaddEXT"
str_glMatrixLoadfEXT: .asciz "glMatrixLoadfEXT"
str_glMatrixMult3x2fNV: .asciz "glMatrixMult3x2fNV"
str_glMatrixMult3x3fNV: .asciz "glMatrixMult3x3fNV"
str_glMatrixMultTranspose3x3fNV: .asciz "glMatrixMultTranspose3x3fNV"
str_glMatrixMultTransposedEXT: .asciz "glMatrixMultTransposedEXT"
str_glMatrixMultTransposefEXT: .asciz "glMatrixMultTransposefEXT"
str_glMatrixMultdEXT: .asciz "glMatrixMultdEXT"
str_glMatrixMultfEXT: .asciz "glMatrixMultfEXT"
str_glMatrixOrthoEXT: .asciz "glMatrixOrthoEXT"
str_glMatrixPopEXT: .asciz "glMatrixPopEXT"
str_glMatrixPushEXT: .asciz "glMatrixPushEXT"
str_glMatrixRotatedEXT: .asciz "glMatrixRotatedEXT"
str_glMatrixRotatefEXT: .asciz "glMatrixRotatefEXT"
str_glMatrixScaledEXT: .asciz "glMatrixScaledEXT"
str_glMatrixScalefEXT: .asciz "glMatrixScalefEXT"
str_glMatrixTranslatedEXT: .asciz "glMatrixTranslatedEXT"
str_glMatrixTranslatefEXT: .asciz "glMatrixTranslatefEXT"
str_glMaxShaderCompilerThreadsKHR: .asciz "glMaxShaderCompilerThreadsKHR"
str_glMemoryBarrier: .asciz "glMemoryBarrier"
str_glMemoryBarrierByRegion: .asciz "glMemoryBarrierByRegion"
str_glMemoryObjectParameterivEXT: .asciz "glMemoryObjectParameterivEXT"
str_glMinSampleShading: .asciz "glMinSampleShading"
str_glMinSampleShadingOES: .asciz "glMinSampleShadingOES"
str_glMultiDrawArraysEXT: .asciz "glMultiDrawArraysEXT"
str_glMultiDrawArraysIndirectEXT: .asciz "glMultiDrawArraysIndirectEXT"
str_glMultiDrawElementsBaseVertexEXT: .asciz "glMultiDrawElementsBaseVertexEXT"
str_glMultiDrawElementsEXT: .asciz "glMultiDrawElementsEXT"
str_glMultiDrawElementsIndirectEXT: .asciz "glMultiDrawElementsIndirectEXT"
str_glNamedBufferStorageExternalEXT: .asciz "glNamedBufferStorageExternalEXT"
str_glNamedBufferStorageMemEXT: .asciz "glNamedBufferStorageMemEXT"
str_glNamedFramebufferSampleLocationsfvNV: .asciz "glNamedFramebufferSampleLocationsfvNV"
str_glObjectLabel: .asciz "glObjectLabel"
str_glObjectLabelKHR: .asciz "glObjectLabelKHR"
str_glObjectPtrLabel: .asciz "glObjectPtrLabel"
str_glObjectPtrLabelKHR: .asciz "glObjectPtrLabelKHR"
str_glPatchParameteri: .asciz "glPatchParameteri"
str_glPatchParameteriEXT: .asciz "glPatchParameteriEXT"
str_glPatchParameteriOES: .asciz "glPatchParameteriOES"
str_glPathCommandsNV: .asciz "glPathCommandsNV"
str_glPathCoordsNV: .asciz "glPathCoordsNV"
str_glPathCoverDepthFuncNV: .asciz "glPathCoverDepthFuncNV"
str_glPathDashArrayNV: .asciz "glPathDashArrayNV"
str_glPathGlyphIndexArrayNV: .asciz "glPathGlyphIndexArrayNV"
str_glPathGlyphIndexRangeNV: .asciz "glPathGlyphIndexRangeNV"
str_glPathGlyphRangeNV: .asciz "glPathGlyphRangeNV"
str_glPathGlyphsNV: .asciz "glPathGlyphsNV"
str_glPathMemoryGlyphIndexArrayNV: .asciz "glPathMemoryGlyphIndexArrayNV"
str_glPathParameterfNV: .asciz "glPathParameterfNV"
str_glPathParameterfvNV: .asciz "glPathParameterfvNV"
str_glPathParameteriNV: .asciz "glPathParameteriNV"
str_glPathParameterivNV: .asciz "glPathParameterivNV"
str_glPathStencilDepthOffsetNV: .asciz "glPathStencilDepthOffsetNV"
str_glPathStencilFuncNV: .asciz "glPathStencilFuncNV"
str_glPathStringNV: .asciz "glPathStringNV"
str_glPathSubCommandsNV: .asciz "glPathSubCommandsNV"
str_glPathSubCoordsNV: .asciz "glPathSubCoordsNV"
str_glPointAlongPathNV: .asciz "glPointAlongPathNV"
str_glPolygonModeNV: .asciz "glPolygonModeNV"
str_glPolygonOffsetClampEXT: .asciz "glPolygonOffsetClampEXT"
str_glPopDebugGroup: .asciz "glPopDebugGroup"
str_glPopDebugGroupKHR: .asciz "glPopDebugGroupKHR"
str_glPopGroupMarkerEXT: .asciz "glPopGroupMarkerEXT"
str_glPrimitiveBoundingBox: .asciz "glPrimitiveBoundingBox"
str_glPrimitiveBoundingBoxEXT: .asciz "glPrimitiveBoundingBoxEXT"
str_glPrimitiveBoundingBoxOES: .asciz "glPrimitiveBoundingBoxOES"
str_glProgramBinaryOES: .asciz "glProgramBinaryOES"
str_glProgramParameteriEXT: .asciz "glProgramParameteriEXT"
str_glProgramPathFragmentInputGenNV: .asciz "glProgramPathFragmentInputGenNV"
str_glProgramUniform1f: .asciz "glProgramUniform1f"
str_glProgramUniform1fEXT: .asciz "glProgramUniform1fEXT"
str_glProgramUniform1fv: .asciz "glProgramUniform1fv"
str_glProgramUniform1fvEXT: .asciz "glProgramUniform1fvEXT"
str_glProgramUniform1i: .asciz "glProgramUniform1i"
str_glProgramUniform1i64NV: .asciz "glProgramUniform1i64NV"
str_glProgramUniform1i64vNV: .asciz "glProgramUniform1i64vNV"
str_glProgramUniform1iEXT: .asciz "glProgramUniform1iEXT"
str_glProgramUniform1iv: .asciz "glProgramUniform1iv"
str_glProgramUniform1ivEXT: .asciz "glProgramUniform1ivEXT"
str_glProgramUniform1ui: .asciz "glProgramUniform1ui"
str_glProgramUniform1ui64NV: .asciz "glProgramUniform1ui64NV"
str_glProgramUniform1ui64vNV: .asciz "glProgramUniform1ui64vNV"
str_glProgramUniform1uiEXT: .asciz "glProgramUniform1uiEXT"
str_glProgramUniform1uiv: .asciz "glProgramUniform1uiv"
str_glProgramUniform1uivEXT: .asciz "glProgramUniform1uivEXT"
str_glProgramUniform2f: .asciz "glProgramUniform2f"
str_glProgramUniform2fEXT: .asciz "glProgramUniform2fEXT"
str_glProgramUniform2fv: .asciz "glProgramUniform2fv"
str_glProgramUniform2fvEXT: .asciz "glProgramUniform2fvEXT"
str_glProgramUniform2i: .asciz "glProgramUniform2i"
str_glProgramUniform2i64NV: .asciz "glProgramUniform2i64NV"
str_glProgramUniform2i64vNV: .asciz "glProgramUniform2i64vNV"
str_glProgramUniform2iEXT: .asciz "glProgramUniform2iEXT"
str_glProgramUniform2iv: .asciz "glProgramUniform2iv"
str_glProgramUniform2ivEXT: .asciz "glProgramUniform2ivEXT"
str_glProgramUniform2ui: .asciz "glProgramUniform2ui"
str_glProgramUniform2ui64NV: .asciz "glProgramUniform2ui64NV"
str_glProgramUniform2ui64vNV: .asciz "glProgramUniform2ui64vNV"
str_glProgramUniform2uiEXT: .asciz "glProgramUniform2uiEXT"
str_glProgramUniform2uiv: .asciz "glProgramUniform2uiv"
str_glProgramUniform2uivEXT: .asciz "glProgramUniform2uivEXT"
str_glProgramUniform3f: .asciz "glProgramUniform3f"
str_glProgramUniform3fEXT: .asciz "glProgramUniform3fEXT"
str_glProgramUniform3fv: .asciz "glProgramUniform3fv"
str_glProgramUniform3fvEXT: .asciz "glProgramUniform3fvEXT"
str_glProgramUniform3i: .asciz "glProgramUniform3i"
str_glProgramUniform3i64NV: .asciz "glProgramUniform3i64NV"
str_glProgramUniform3i64vNV: .asciz "glProgramUniform3i64vNV"
str_glProgramUniform3iEXT: .asciz "glProgramUniform3iEXT"
str_glProgramUniform3iv: .asciz "glProgramUniform3iv"
str_glProgramUniform3ivEXT: .asciz "glProgramUniform3ivEXT"
str_glProgramUniform3ui: .asciz "glProgramUniform3ui"
str_glProgramUniform3ui64NV: .asciz "glProgramUniform3ui64NV"
str_glProgramUniform3ui64vNV: .asciz "glProgramUniform3ui64vNV"
str_glProgramUniform3uiEXT: .asciz "glProgramUniform3uiEXT"
str_glProgramUniform3uiv: .asciz "glProgramUniform3uiv"
str_glProgramUniform3uivEXT: .asciz "glProgramUniform3uivEXT"
str_glProgramUniform4f: .asciz "glProgramUniform4f"
str_glProgramUniform4fEXT: .asciz "glProgramUniform4fEXT"
str_glProgramUniform4fv: .asciz "glProgramUniform4fv"
str_glProgramUniform4fvEXT: .asciz "glProgramUniform4fvEXT"
str_glProgramUniform4i: .asciz "glProgramUniform4i"
str_glProgramUniform4i64NV: .asciz "glProgramUniform4i64NV"
str_glProgramUniform4i64vNV: .asciz "glProgramUniform4i64vNV"
str_glProgramUniform4iEXT: .asciz "glProgramUniform4iEXT"
str_glProgramUniform4iv: .asciz "glProgramUniform4iv"
str_glProgramUniform4ivEXT: .asciz "glProgramUniform4ivEXT"
str_glProgramUniform4ui: .asciz "glProgramUniform4ui"
str_glProgramUniform4ui64NV: .asciz "glProgramUniform4ui64NV"
str_glProgramUniform4ui64vNV: .asciz "glProgramUniform4ui64vNV"
str_glProgramUniform4uiEXT: .asciz "glProgramUniform4uiEXT"
str_glProgramUniform4uiv: .asciz "glProgramUniform4uiv"
str_glProgramUniform4uivEXT: .asciz "glProgramUniform4uivEXT"
str_glProgramUniformHandleui64IMG: .asciz "glProgramUniformHandleui64IMG"
str_glProgramUniformHandleui64NV: .asciz "glProgramUniformHandleui64NV"
str_glProgramUniformHandleui64vIMG: .asciz "glProgramUniformHandleui64vIMG"
str_glProgramUniformHandleui64vNV: .asciz "glProgramUniformHandleui64vNV"
str_glProgramUniformMatrix2fv: .asciz "glProgramUniformMatrix2fv"
str_glProgramUniformMatrix2fvEXT: .asciz "glProgramUniformMatrix2fvEXT"
str_glProgramUniformMatrix2x3fv: .asciz "glProgramUniformMatrix2x3fv"
str_glProgramUniformMatrix2x3fvEXT: .asciz "glProgramUniformMatrix2x3fvEXT"
str_glProgramUniformMatrix2x4fv: .asciz "glProgramUniformMatrix2x4fv"
str_glProgramUniformMatrix2x4fvEXT: .asciz "glProgramUniformMatrix2x4fvEXT"
str_glProgramUniformMatrix3fv: .asciz "glProgramUniformMatrix3fv"
str_glProgramUniformMatrix3fvEXT: .asciz "glProgramUniformMatrix3fvEXT"
str_glProgramUniformMatrix3x2fv: .asciz "glProgramUniformMatrix3x2fv"
str_glProgramUniformMatrix3x2fvEXT: .asciz "glProgramUniformMatrix3x2fvEXT"
str_glProgramUniformMatrix3x4fv: .asciz "glProgramUniformMatrix3x4fv"
str_glProgramUniformMatrix3x4fvEXT: .asciz "glProgramUniformMatrix3x4fvEXT"
str_glProgramUniformMatrix4fv: .asciz "glProgramUniformMatrix4fv"
str_glProgramUniformMatrix4fvEXT: .asciz "glProgramUniformMatrix4fvEXT"
str_glProgramUniformMatrix4x2fv: .asciz "glProgramUniformMatrix4x2fv"
str_glProgramUniformMatrix4x2fvEXT: .asciz "glProgramUniformMatrix4x2fvEXT"
str_glProgramUniformMatrix4x3fv: .asciz "glProgramUniformMatrix4x3fv"
str_glProgramUniformMatrix4x3fvEXT: .asciz "glProgramUniformMatrix4x3fvEXT"
str_glPushDebugGroup: .asciz "glPushDebugGroup"
str_glPushDebugGroupKHR: .asciz "glPushDebugGroupKHR"
str_glPushGroupMarkerEXT: .asciz "glPushGroupMarkerEXT"
str_glQueryCounterEXT: .asciz "glQueryCounterEXT"
str_glRasterSamplesEXT: .asciz "glRasterSamplesEXT"
str_glReadBufferIndexedEXT: .asciz "glReadBufferIndexedEXT"
str_glReadBufferNV: .asciz "glReadBufferNV"
str_glReadnPixels: .asciz "glReadnPixels"
str_glReadnPixelsEXT: .asciz "glReadnPixelsEXT"
str_glReadnPixelsKHR: .asciz "glReadnPixelsKHR"
str_glReleaseKeyedMutexWin32EXT: .asciz "glReleaseKeyedMutexWin32EXT"
str_glRenderbufferStorageMultisampleANGLE: .asciz "glRenderbufferStorageMultisampleANGLE"
str_glRenderbufferStorageMultisampleAPPLE: .asciz "glRenderbufferStorageMultisampleAPPLE"
str_glRenderbufferStorageMultisampleEXT: .asciz "glRenderbufferStorageMultisampleEXT"
str_glRenderbufferStorageMultisampleIMG: .asciz "glRenderbufferStorageMultisampleIMG"
str_glRenderbufferStorageMultisampleNV: .asciz "glRenderbufferStorageMultisampleNV"
str_glResolveDepthValuesNV: .asciz "glResolveDepthValuesNV"
str_glResolveMultisampleFramebufferAPPLE: .asciz "glResolveMultisampleFramebufferAPPLE"
str_glSampleMaski: .asciz "glSampleMaski"
str_glSamplerParameterIiv: .asciz "glSamplerParameterIiv"
str_glSamplerParameterIivEXT: .asciz "glSamplerParameterIivEXT"
str_glSamplerParameterIivOES: .asciz "glSamplerParameterIivOES"
str_glSamplerParameterIuiv: .asciz "glSamplerParameterIuiv"
str_glSamplerParameterIuivEXT: .asciz "glSamplerParameterIuivEXT"
str_glSamplerParameterIuivOES: .asciz "glSamplerParameterIuivOES"
str_glScissorArrayvNV: .asciz "glScissorArrayvNV"
str_glScissorArrayvOES: .asciz "glScissorArrayvOES"
str_glScissorIndexedNV: .asciz "glScissorIndexedNV"
str_glScissorIndexedOES: .asciz "glScissorIndexedOES"
str_glScissorIndexedvNV: .asciz "glScissorIndexedvNV"
str_glScissorIndexedvOES: .asciz "glScissorIndexedvOES"
str_glSelectPerfMonitorCountersAMD: .asciz "glSelectPerfMonitorCountersAMD"
str_glSemaphoreParameterui64vEXT: .asciz "glSemaphoreParameterui64vEXT"
str_glSetFenceNV: .asciz "glSetFenceNV"
str_glSignalSemaphoreEXT: .asciz "glSignalSemaphoreEXT"
str_glSignalVkFenceNV: .asciz "glSignalVkFenceNV"
str_glSignalVkSemaphoreNV: .asciz "glSignalVkSemaphoreNV"
str_glStartTilingQCOM: .asciz "glStartTilingQCOM"
str_glStencilFillPathInstancedNV: .asciz "glStencilFillPathInstancedNV"
str_glStencilFillPathNV: .asciz "glStencilFillPathNV"
str_glStencilStrokePathInstancedNV: .asciz "glStencilStrokePathInstancedNV"
str_glStencilStrokePathNV: .asciz "glStencilStrokePathNV"
str_glStencilThenCoverFillPathInstancedNV: .asciz "glStencilThenCoverFillPathInstancedNV"
str_glStencilThenCoverFillPathNV: .asciz "glStencilThenCoverFillPathNV"
str_glStencilThenCoverStrokePathInstancedNV: .asciz "glStencilThenCoverStrokePathInstancedNV"
str_glStencilThenCoverStrokePathNV: .asciz "glStencilThenCoverStrokePathNV"
str_glSubpixelPrecisionBiasNV: .asciz "glSubpixelPrecisionBiasNV"
str_glTestFenceNV: .asciz "glTestFenceNV"
str_glTexBuffer: .asciz "glTexBuffer"
str_glTexBufferEXT: .asciz "glTexBufferEXT"
str_glTexBufferOES: .asciz "glTexBufferOES"
str_glTexBufferRange: .asciz "glTexBufferRange"
str_glTexBufferRangeEXT: .asciz "glTexBufferRangeEXT"
str_glTexBufferRangeOES: .asciz "glTexBufferRangeOES"
str_glTexImage3DOES: .asciz "glTexImage3DOES"
str_glTexPageCommitmentEXT: .asciz "glTexPageCommitmentEXT"
str_glTexParameterIiv: .asciz "glTexParameterIiv"
str_glTexParameterIivEXT: .asciz "glTexParameterIivEXT"
str_glTexParameterIivOES: .asciz "glTexParameterIivOES"
str_glTexParameterIuiv: .asciz "glTexParameterIuiv"
str_glTexParameterIuivEXT: .asciz "glTexParameterIuivEXT"
str_glTexParameterIuivOES: .asciz "glTexParameterIuivOES"
str_glTexStorage1DEXT: .asciz "glTexStorage1DEXT"
str_glTexStorage2DEXT: .asciz "glTexStorage2DEXT"
str_glTexStorage2DMultisample: .asciz "glTexStorage2DMultisample"
str_glTexStorage3DEXT: .asciz "glTexStorage3DEXT"
str_glTexStorage3DMultisample: .asciz "glTexStorage3DMultisample"
str_glTexStorage3DMultisampleOES: .asciz "glTexStorage3DMultisampleOES"
str_glTexStorageMem2DEXT: .asciz "glTexStorageMem2DEXT"
str_glTexStorageMem2DMultisampleEXT: .asciz "glTexStorageMem2DMultisampleEXT"
str_glTexStorageMem3DEXT: .asciz "glTexStorageMem3DEXT"
str_glTexStorageMem3DMultisampleEXT: .asciz "glTexStorageMem3DMultisampleEXT"
str_glTexSubImage3DOES: .asciz "glTexSubImage3DOES"
str_glTextureFoveationParametersQCOM: .asciz "glTextureFoveationParametersQCOM"
str_glTextureStorage1DEXT: .asciz "glTextureStorage1DEXT"
str_glTextureStorage2DEXT: .asciz "glTextureStorage2DEXT"
str_glTextureStorage3DEXT: .asciz "glTextureStorage3DEXT"
str_glTextureStorageMem2DEXT: .asciz "glTextureStorageMem2DEXT"
str_glTextureStorageMem2DMultisampleEXT: .asciz "glTextureStorageMem2DMultisampleEXT"
str_glTextureStorageMem3DEXT: .asciz "glTextureStorageMem3DEXT"
str_glTextureStorageMem3DMultisampleEXT: .asciz "glTextureStorageMem3DMultisampleEXT"
str_glTextureViewEXT: .asciz "glTextureViewEXT"
str_glTextureViewOES: .asciz "glTextureViewOES"
str_glTransformPathNV: .asciz "glTransformPathNV"
str_glUniform1i64NV: .asciz "glUniform1i64NV"
str_glUniform1i64vNV: .asciz "glUniform1i64vNV"
str_glUniform1ui64NV: .asciz "glUniform1ui64NV"
str_glUniform1ui64vNV: .asciz "glUniform1ui64vNV"
str_glUniform2i64NV: .asciz "glUniform2i64NV"
str_glUniform2i64vNV: .asciz "glUniform2i64vNV"
str_glUniform2ui64NV: .asciz "glUniform2ui64NV"
str_glUniform2ui64vNV: .asciz "glUniform2ui64vNV"
str_glUniform3i64NV: .asciz "glUniform3i64NV"
str_glUniform3i64vNV: .asciz "glUniform3i64vNV"
str_glUniform3ui64NV: .asciz "glUniform3ui64NV"
str_glUniform3ui64vNV: .asciz "glUniform3ui64vNV"
str_glUniform4i64NV: .asciz "glUniform4i64NV"
str_glUniform4i64vNV: .asciz "glUniform4i64vNV"
str_glUniform4ui64NV: .asciz "glUniform4ui64NV"
str_glUniform4ui64vNV: .asciz "glUniform4ui64vNV"
str_glUniformHandleui64IMG: .asciz "glUniformHandleui64IMG"
str_glUniformHandleui64NV: .asciz "glUniformHandleui64NV"
str_glUniformHandleui64vIMG: .asciz "glUniformHandleui64vIMG"
str_glUniformHandleui64vNV: .asciz "glUniformHandleui64vNV"
str_glUniformMatrix2x3fvNV: .asciz "glUniformMatrix2x3fvNV"
str_glUniformMatrix2x4fvNV: .asciz "glUniformMatrix2x4fvNV"
str_glUniformMatrix3x2fvNV: .asciz "glUniformMatrix3x2fvNV"
str_glUniformMatrix3x4fvNV: .asciz "glUniformMatrix3x4fvNV"
str_glUniformMatrix4x2fvNV: .asciz "glUniformMatrix4x2fvNV"
str_glUniformMatrix4x3fvNV: .asciz "glUniformMatrix4x3fvNV"
str_glUnmapBufferOES: .asciz "glUnmapBufferOES"
str_glUseProgramStages: .asciz "glUseProgramStages"
str_glUseProgramStagesEXT: .asciz "glUseProgramStagesEXT"
str_glValidateProgramPipeline: .asciz "glValidateProgramPipeline"
str_glValidateProgramPipelineEXT: .asciz "glValidateProgramPipelineEXT"
str_glVertexAttribBinding: .asciz "glVertexAttribBinding"
str_glVertexAttribDivisorANGLE: .asciz "glVertexAttribDivisorANGLE"
str_glVertexAttribDivisorEXT: .asciz "glVertexAttribDivisorEXT"
str_glVertexAttribDivisorNV: .asciz "glVertexAttribDivisorNV"
str_glVertexAttribFormat: .asciz "glVertexAttribFormat"
str_glVertexAttribIFormat: .asciz "glVertexAttribIFormat"
str_glVertexBindingDivisor: .asciz "glVertexBindingDivisor"
str_glViewportArrayvNV: .asciz "glViewportArrayvNV"
str_glViewportArrayvOES: .asciz "glViewportArrayvOES"
str_glViewportIndexedfNV: .asciz "glViewportIndexedfNV"
str_glViewportIndexedfOES: .asciz "glViewportIndexedfOES"
str_glViewportIndexedfvNV: .asciz "glViewportIndexedfvNV"
str_glViewportIndexedfvOES: .asciz "glViewportIndexedfvOES"
str_glViewportPositionWScaleNV: .asciz "glViewportPositionWScaleNV"
str_glViewportSwizzleNV: .asciz "glViewportSwizzleNV"
str_glWaitSemaphoreEXT: .asciz "glWaitSemaphoreEXT"
str_glWaitSyncAPPLE: .asciz "glWaitSyncAPPLE"
str_glWaitVkSemaphoreNV: .asciz "glWaitVkSemaphoreNV"
str_glWeightPathsNV: .asciz "glWeightPathsNV"
str_glWindowRectanglesEXT: .asciz "glWindowRectanglesEXT"
.section .note.GNU-stack,"",@progbits
