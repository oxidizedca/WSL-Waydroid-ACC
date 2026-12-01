/* Synchronous guest context extension: not bionic's ucontext_t. */
#include <errno.h>
#include <signal.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include <libucontext/libucontext.h>
struct guest_uc {
    libucontext_ucontext_t regs;
    uint64_t sigmask[16];
    struct libucontext_fpstate fp;
};
_Static_assert(offsetof(struct guest_uc, sigmask)==296 && offsetof(struct guest_uc, fp)==424 &&
               offsetof(struct libucontext_fpstate,mxcsr)==24 && sizeof(sigset_t)==8,"glibc x86-64 ABI");
int guest_ctx_state(struct guest_uc *out, const struct guest_uc *in) {
    uintptr_t ssp=0;
    __asm__("rdsspq %0":"+r"(ssp));
    if (ssp) { errno=ENOTSUP; return -1; } /* no fabricated shadow stacks */
    if (out) {
        out->regs.uc_mcontext.fpregs=&out->fp;
        __asm__ volatile("fnstenv %0; fldenv %0; stmxcsr %1"
                         :"=m"(out->fp),"=m"(out->fp.mxcsr)::"memory");
    }
    sigset_t mask, prev;
    if(in) memcpy(&mask,in->sigmask,sizeof mask);
    if(sigprocmask(SIG_SETMASK,in?&mask:NULL,out?&prev:NULL))return -1;
    if(out){memset(out->sigmask,0,sizeof out->sigmask);memcpy(out->sigmask,&prev,sizeof prev);}
    if(in) __asm__ volatile("fldenv %0; ldmxcsr %1"::"m"(*in->regs.uc_mcontext.fpregs),"m"(in->fp.mxcsr):"memory");
    return 0;
}
