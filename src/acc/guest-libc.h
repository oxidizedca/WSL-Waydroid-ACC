/* x86-64 Linux/glibc guest -> bionic. Host calls in this file keep their
 * native ABI; only the private loader's guest lookup sees these adapters. */
typedef struct { uint64_t w[16]; } guest_sigset;
typedef struct {
    void (*handler)(int);
    guest_sigset mask;
    int flags;
    void (*restorer)(void);
} guest_sigaction_t;
_Static_assert(sizeof(guest_sigaction_t)==152 && sizeof(sigset_t)==8,"x86-64 signal ABI");
static void gs_out(guest_sigset *s,sigset_t h){ memset(s,0,sizeof *s); memcpy(s,&h,sizeof h); }
static sigset_t gs_in(const guest_sigset *s){ sigset_t h; memcpy(&h,s,sizeof h); return h; }
static int g_sigaction(int sig,const guest_sigaction_t *in,guest_sigaction_t *out){
    if(sig==32 || sig==33){errno=EINVAL;return -1;}
    struct sigaction h={0}, o={0};
    if(in){ h.sa_flags=in->flags; h.sa_handler=in->handler; h.sa_mask=gs_in(&in->mask); h.sa_restorer=in->restorer; }
    int rc=sigaction(sig,in?&h:NULL,out?&o:NULL);
    if(!rc && out){out->handler=o.sa_handler;out->flags=o.sa_flags;gs_out(&out->mask,o.sa_mask);out->restorer=o.sa_restorer;}
    return rc;
}
static int gs_mask(int thread,int how,const guest_sigset *in,guest_sigset *out){
    sigset_t h=0,o=0; if(in)h=gs_in(in);
    int rc=thread?pthread_sigmask(how,in?&h:NULL,out?&o:NULL):sigprocmask(how,in?&h:NULL,out?&o:NULL);
    if(!rc&&out)gs_out(out,o);
    return rc;
}
static int g_sigprocmask(int how,const guest_sigset*s,guest_sigset*o){return gs_mask(0,how,s,o);}
static int g_pthread_sigmask(int how,const guest_sigset*s,guest_sigset*o){return gs_mask(1,how,s,o);}
static int g_sigemptyset(guest_sigset*s){memset(s,0,sizeof *s);return 0;}
static int g_sigfillset(guest_sigset*s){g_sigemptyset(s);s->w[0]=UINT64_MAX & ~(UINT64_C(3)<<31);return 0;}
static int gs_bit(guest_sigset *s,int sig,int add){
    if((unsigned)sig-1>=64 || sig==32 || sig==33){errno=EINVAL;return -1;}
    uint64_t bit=UINT64_C(1)<<(sig-1);
    if(add)s->w[0]|=bit;else s->w[0]&=~bit;return 0;
}
static int g_sigaddset(guest_sigset*s,int sig){return gs_bit(s,sig,1);}
static int g_sigdelset(guest_sigset*s,int sig){return gs_bit(s,sig,0);}
#include "guest-netdb.h"
#include "guest-regex.h"
#include "guest-langinfo.h"
#include "guest-f128.h"
#define GUEST_EXPORT(sym) if(!strcmp(n,#sym)) return (void*)g_##sym
static void *guest_libc_lookup(const char *n) {
    if(!strcmp(n,"__nl_langinfo_l"))return (void*)g_nl_langinfo_l;
    GUEST_EXPORT(nl_langinfo_l); GUEST_EXPORT(nl_langinfo);
    GUEST_EXPORT(strfromf128); if(!strcmp(n,"strtof128"))return (void*)strtold;
    GUEST_EXPORT(regcomp); GUEST_EXPORT(regexec); GUEST_EXPORT(regfree); GUEST_EXPORT(regerror);
    GUEST_EXPORT(getaddrinfo); GUEST_EXPORT(freeaddrinfo); GUEST_EXPORT(gai_strerror); GUEST_EXPORT(getnameinfo);
    GUEST_EXPORT(sigaction); GUEST_EXPORT(sigemptyset); GUEST_EXPORT(sigfillset);
    GUEST_EXPORT(sigaddset); GUEST_EXPORT(sigdelset); GUEST_EXPORT(pthread_sigmask); GUEST_EXPORT(sigprocmask);
    return NULL;
}
#undef GUEST_EXPORT
