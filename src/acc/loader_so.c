/* Map guest x86-64 ELF libraries into an Android process. Guest relocations use
 * the mapped libraries and ABI adapters; bionic supplies the host runtime. */
#define _GNU_SOURCE
#ifndef ACC_GUEST_RUNTIME
#define ACC_GUEST_RUNTIME "/vendor/lib64/waydroid-acc/gles"
#endif
#include <stdio.h>
#include <stdlib.h>
#include <malloc.h>
#include <ctype.h>
#include <string.h>
#include <errno.h>
#include <stdint.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <elf.h>
#include <dlfcn.h>
#include <signal.h>
#include <math.h>
#include <stdarg.h>
#include <stdatomic.h>
#include <sys/syscall.h>
#include <setjmp.h>
#include <limits.h>
#include <linux/futex.h>
#include <time.h>
#include <pthread.h>
#include <wchar.h>
#include <wctype.h>
#include <locale.h>
#include <ucontext.h>

#define MAXLIBS 16
struct guest_link_map { uintptr_t bias; char *name; Elf64_Dyn *dyn; struct guest_link_map *next,*prev; };
typedef struct {
    void *base;
    uint64_t minv, mapsize;
    Elf64_Sym *syms;
    const char *strs;
    size_t strsz, nsyms;
    uint64_t init_arr, init_arrsz, init_fn;
    void *eh_hdr;                 /* PT_GNU_EH_FRAME */
    Elf64_Phdr *phdrs;            /* Program headers exposed to unwinders through dl_iterate_phdr. */
    int phnum;
    void *tls_block;
    size_t tls_size;
    const void *tls_init;         /* Initial bytes from the module's PT_TLS segment. */
    size_t tls_init_size;
    unsigned short glibc_base_ver;
    int needs_glibc;
    const Elf64_Half *versions;
    struct guest_link_map link;
    char name[128];
} lib_t;
static lib_t g_libs[MAXLIBS];
static _Atomic int g_nlibs;
/* DT_NEEDED and constructors may re-enter the guest loader on this thread. */
static pthread_mutex_t guest_load_lock=PTHREAD_RECURSIVE_MUTEX_INITIALIZER_NP;

/* ---------- shims ---------- */
/* Link to bionic's four-argument FORTIFY entry, not the plain memset shim. */
extern void *__memset_chk(void *, int, size_t, size_t);

static void *shim_memcpy(void *d, const void *s, size_t n) {
    volatile unsigned char *dd = d; const volatile unsigned char *ss = s;
    while (n--) *dd++ = *ss++;
    return d;
}
static void *shim_memset(void *d, int c, size_t n) {
    /* This DSO is linked by bionic; the private ELF loader only redirects
     * imports in its manually mapped objects, not this DSO's own PLT. */
    return memset(d, c, n);
}
static void *shim_memmove(void *d, const void *s, size_t n) {
    volatile unsigned char *dd = d; const volatile unsigned char *ss = s;
    if (dd < ss) { while (n--) *dd++ = *ss++; }
    else { dd += n; ss += n; while (n--) *--dd = *--ss; }
    return d;
}
#include "guest-exit.h"
static const char *libshort(const char *n) {
    const char *s = strrchr(n, '/');
    return s ? s + 1 : n;
}
/* Translate a mapped address into a module and a library-relative offset. */
static int lib_of(unsigned long a, unsigned long *off) {
    for (int i = 0; i < g_nlibs; i++) {
        unsigned long bb = (unsigned long)g_libs[i].base;
        if (a >= bb && a < bb + g_libs[i].mapsize) { if (off) *off = a - bb; return i; }
    }
    return -1;
}
/* Guest streams reaching this path are bionic streams. Forward exactly once:
 * no temporary string (which would truncate or lose embedded NULs). */
#include "guest-format.h"
static int shim_fprintf(FILE *stream, const char *fmt, ...) {
    va_list ap; va_start(ap, fmt);
    int result = gf_vfprintf(stream, fmt, ap);
    va_end(ap);
    return result;
}
static int *shim_errno(void) { return &errno; }
static int shim_bcmp(const void *a, const void *b, size_t n) { return memcmp(a, b, n); }
static void shim_assert_fail(const char *a, const char *b, unsigned int c, const char *d) {
    fprintf(stderr, "[assert] %s %s (%u) at %s\n", a?a:"", b?b:"", c, d?d:"");
    abort();
}
struct tls_index { size_t module; size_t offset; };
/* Guest TLS module IDs start at one. Each thread gets its own module block; the sink
 * supplies an address when thread state is unavailable. */
static char g_tls_sink[0x1000];
static void *tls_block_by_mod(int mod);
static long shim_sysconf_compat(int name);
static void r69_tls_sink_note(int mod, size_t off, size_t sz);
static void *shim_tls_get_addr(struct tls_index *ti) {
    if (!ti || !ti->module) return g_tls_sink;
    int mod = (int)ti->module;
    void *blk = tls_block_by_mod(mod);
    if (!blk) { r69_tls_sink_note(mod, ti->offset, 0); return g_tls_sink + (ti->offset & 0xfff); }
    if (mod <= MAXLIBS && g_libs[mod - 1].tls_size && ti->offset >= g_libs[mod - 1].tls_size) {
        r69_tls_sink_note(mod, ti->offset, g_libs[mod - 1].tls_size);
        return g_tls_sink + (ti->offset & 0xfff);
    }
    return (char *)blk + ti->offset;
}
static void *shim_dlopen(const char *p, int f);
static void *shim_dlsym(void *h, const char *n);
static int shim_dlclose(void *h) { (void)h; return 0; }

/* These operations interpret the guest glibc mutex layout, including its mutex kind and
 * recursion count. */
/* Thread IDs identify owners and per-thread TLS state. */
static int my_tid(void) { return (int)syscall(__NR_gettid); }
static int futex_op(int *uaddr, int op, int val) {
    return (int)syscall(__NR_futex, uaddr, op, val, NULL, NULL, 0);
}
static int shim_mutex_init(void *m, const void *attr) {
    memset(m, 0, 40);
    int kind = 0;
    if (attr) kind = (*(const int *)attr) & 3;
    *(int *)((char *)m + 16) = kind;
    return 0;
}
static int shim_mutex_lock(void *m) {
    volatile int *lock = (int *)m;
    unsigned *count = (unsigned *)((char *)m + 4);
    int *owner = (int *)((char *)m + 8);
    int *kind = (int *)((char *)m + 16);
    int expect = 0, me = my_tid();
    if (!__atomic_compare_exchange_n(lock, &expect, 1, 0, __ATOMIC_ACQUIRE, __ATOMIC_RELAXED)) {
        if ((*kind == 1 || *kind == 2) && __atomic_load_n(owner, __ATOMIC_RELAXED) == me) {
            if (*kind == 2) return EDEADLK;
            if (*count == UINT_MAX) return EAGAIN;
            ++*count; return 0;
        }
        /* Acquire as state 2 even after waking: other waiters may remain. */
        while (__atomic_exchange_n(lock, 2, __ATOMIC_ACQUIRE) != 0)
            futex_op((int *)lock, FUTEX_WAIT_PRIVATE, 2);
    }
    __atomic_store_n(owner, me, __ATOMIC_RELAXED);
    return 0;
}
static int shim_mutex_trylock(void *m) {
    int *lock = m, *owner = (int *)((char *)m + 8);
    unsigned *count = (unsigned *)((char *)m + 4);
    int kind = *(int *)((char *)m + 16), expect = 0, me = my_tid();
    if (__atomic_compare_exchange_n(lock, &expect, 1, 0, __ATOMIC_ACQUIRE, __ATOMIC_RELAXED)) {
        __atomic_store_n(owner, me, __ATOMIC_RELAXED); return 0;
    }
    if (kind == 1 && __atomic_load_n(owner, __ATOMIC_RELAXED) == me) {
        if (*count == UINT_MAX) return EAGAIN;
        ++*count; return 0;
    }
    return EBUSY;
}
static int shim_mutex_unlock(void *m) {
    int *lock = m, *owner = (int *)((char *)m + 8);
    unsigned *count = (unsigned *)((char *)m + 4);
    int kind = *(int *)((char *)m + 16);
    if ((kind == 1 || kind == 2) && __atomic_load_n(owner, __ATOMIC_RELAXED) != my_tid()) return EPERM;
    if (kind == 1 && *count) { --*count; return 0; }
    __atomic_store_n(owner, 0, __ATOMIC_RELAXED);
    if (__atomic_exchange_n(lock, 0, __ATOMIC_RELEASE) == 2)
        futex_op(lock, FUTEX_WAKE_PRIVATE, 1);
    return 0;
}
static int shim_mutex_destroy(void *m) { (void)m; return 0; }
static int shim_mutexattr_init(void *a) { *(int *)a = 0; return 0; }
static int shim_mutexattr_destroy(void *a) { (void)a; return 0; }
static int shim_mutexattr_settype(void *a, int t) { *(int *)a = (*(int *)a & ~3) | (t & 3); return 0; }
static int shim_mutexattr_gettype(const void *a, int *t) { *t = (*(const int *)a) & 3; return 0; }

/* Guest condition attributes occupy four bytes. Read and write the guest representation
 * here. */
static int shim_condattr_init(void *a) { *(int *)a = 0; return 0; }
static int shim_condattr_destroy(void *a) { (void)a; return 0; }
static int shim_condattr_setclock(void *a, int clock) { if (clock != CLOCK_REALTIME && clock != CLOCK_MONOTONIC) return EINVAL; *(int *)a = clock; return 0; }
static int shim_condattr_getclock(const void *a, int *clock) { *clock = *(const int *)a; return 0; }
static int shim_cond_init(void *c, const void *attr) {
    memset(c, 0, 48);
    int clock = attr ? *(const int *)attr : 0;   /* 0 = CLOCK_REALTIME */
    *(int *)((char *)c + 4) = clock;
    return 0;
}
static int shim_cond_destroy(void *c) { (void)c; return 0; }
static int shim_cond_signal(void *c) {
    __atomic_add_fetch((int *)c, 1, __ATOMIC_RELEASE);
    futex_op((int *)c, FUTEX_WAKE_PRIVATE, 1);
    return 0;
}
static int shim_cond_broadcast(void *c) {
    __atomic_add_fetch((int *)c, 1, __ATOMIC_RELEASE);
    futex_op((int *)c, FUTEX_WAKE_PRIVATE, 0x7fffffff);
    return 0;
}
static int shim_cond_wait(void *c, void *m) {
    int seq = __atomic_load_n((int *)c, __ATOMIC_ACQUIRE);
    shim_mutex_unlock(m);
    futex_op((int *)c, FUTEX_WAIT_PRIVATE, seq);
    shim_mutex_lock(m);
    return 0;
}
static int shim_cond_timedwait(void *c, void *m, const struct timespec *abstime) {
    int clock = *(int *)((char *)c + 4);
    int seq = __atomic_load_n((int *)c, __ATOMIC_ACQUIRE);
    if (abstime->tv_nsec < 0 || abstime->tv_nsec >= 1000000000L) return EINVAL;
    int e = shim_mutex_unlock(m);
    if (e) return e;
    if (abstime->tv_sec < 0) e = ETIMEDOUT;
    else {
        /* FUTEX_WAIT_BITSET accepts an absolute deadline in the chosen clock. */
        int op = FUTEX_WAIT_BITSET | FUTEX_PRIVATE_FLAG;
        if (clock == CLOCK_REALTIME) op |= FUTEX_CLOCK_REALTIME;
        do {
            e = syscall(__NR_futex, c, op, seq, abstime, NULL, FUTEX_BITSET_MATCH_ANY) < 0 ? errno : 0;
        } while (e == EINTR);
        if (e == EAGAIN) e = 0; /* signal between observing seq and waiting */
    }
    int lock_error = shim_mutex_lock(m);
    return lock_error ? lock_error : e;
}

static int env_on(const char *n);
static void dbg_s(const char *s);
static void dbg_hex(unsigned long v);
static void dbg_ptr(const void *p);
static void dbg_dec(long v);
/* One private futex per guest once object. 0=fresh, 2=published,
 * otherwise (owner TID << 2)|1. Preserve this shim's same-thread recursion
 * exception without serializing independent initializers. */
static int shim_pthread_once(void *once, void (*init)(void)) {
    int *st = once;
    if (!once || !init) return EINVAL;
    int state = __atomic_load_n(st, __ATOMIC_ACQUIRE);
    if (state == 2) return 0;
    int mine = (int)(((unsigned)my_tid() << 2) | 1);
    for (;;) {
        if (state == 2 || state == mine) return 0;
        if (!state) {
            if (!__atomic_compare_exchange_n(st, &state, mine, 0, __ATOMIC_ACQUIRE, __ATOMIC_ACQUIRE))
                continue;
            init();
            __atomic_store_n(st, 2, __ATOMIC_RELEASE);
            futex_op(st, FUTEX_WAKE_PRIVATE, INT_MAX);
            return 0;
        }
        futex_op(st, FUTEX_WAIT_PRIVATE, state);
        state = __atomic_load_n(st, __ATOMIC_ACQUIRE);
    }
}
static void shim_call_once(void *flag, void (*fn)(void)) { (void)shim_pthread_once(flag, fn); }

/* glibc ctype lookup tables. */
static unsigned short g_ctype_b[384];
static int32_t g_ctype_lower[384], g_ctype_upper[384];
/* The guest uses the x86-64 glibc C-locale tables, indexed -128..255.
 * A *_loc accessor returns the address of the pointer, not the table. */
static const unsigned short *g_b_slot = g_ctype_b + 128;
static const int32_t *g_lower_slot = g_ctype_lower + 128, *g_upper_slot = g_ctype_upper + 128;
static pthread_once_t g_ctype_once = PTHREAD_ONCE_INIT; /* host-side object */
static void init_ctype(void) {
    for (int c = -128; c <= 255; c++) {
        int upper = c >= 'A' && c <= 'Z', lower = c >= 'a' && c <= 'z';
        int digit = c >= '0' && c <= '9', alnum = upper || lower || digit;
        int graph = c >= 33 && c <= 126, space = c == 32 || (c >= 9 && c <= 13);
        int hex = digit || (c >= 'A' && c <= 'F') || (c >= 'a' && c <= 'f');
        g_ctype_b[c+128] = (upper<<8) | (lower<<9) | ((upper||lower)<<10) |
            (digit<<11) | (hex<<12) | (space<<13) | ((c>=32 && c<=126)<<14) |
            (graph<<15) | (c==9 || c==32) | (((c>=0 && c<32) || c==127)<<1) |
            ((graph && !alnum)<<2) | (alnum<<3);
        int v = c < -1 ? c + 256 : c;
        g_ctype_lower[c+128] = upper ? c + 32 : v;
        g_ctype_upper[c+128] = lower ? c - 32 : v;
    }
}
static const unsigned short **shim_ctype_b_loc(void) { pthread_once(&g_ctype_once,init_ctype); return &g_b_slot; }
static const int32_t **shim_ctype_tolower_loc(void) { pthread_once(&g_ctype_once,init_ctype); return &g_lower_slot; }
static const int32_t **shim_ctype_toupper_loc(void) { pthread_once(&g_ctype_once,init_ctype); return &g_upper_slot; }
static char *shim_xpg_basename(char *p) {
    if (!p || !*p) return (char *)".";
    char *s = strrchr(p, '/');
    if (!s) return p;
    if (s[1]) return s + 1;

    /* glibc returns a slice of the caller's buffer, not bionic's scratch
     * string. For an all-slash path the last slash is already terminated. */
    char *end = s;
    while (end > p && end[-1] == '/') --end;
    if (end == p) return s;
    *end = '\0';
    while (end > p && end[-1] != '/') --end;
    return end;
}
static int shim_printf_chk(int flag, const char *fmt, ...) {
    (void)flag;
    va_list ap; va_start(ap, fmt);
    int r = gf_vfprintf(stdout, fmt, ap);
    va_end(ap);
    return r;
}
static int shim_vfprintf_chk(FILE *f, int flag, const char *fmt, va_list ap) {
    (void)flag;
    return gf_vfprintf(f, fmt, ap);
}
/* glibc's wide-character *_chk capacities count wchar_t elements.
 * Compare counts directly (no possibly overflowing byte multiplication). */
static void shim_check_capacity(size_t requested, size_t available) {
    if (requested > available) abort();
}
static int shim_vswprintf_chk(wchar_t *s, size_t n, int flag, size_t slen, const wchar_t *fmt, va_list ap) {
    (void)flag; shim_check_capacity(n, slen);
    return gf_vswprintf(s, n, fmt, ap);
}
static void shim_longjmp_chk(void *env, int val) { longjmp((struct __jmp_buf_tag *)env, val); }
static size_t shim_mbstowcs_chk(wchar_t *d, const char *s, size_t n, size_t dl) { shim_check_capacity(n, dl); return mbstowcs(d, s, n); }
static wchar_t *shim_wcsncpy_chk(wchar_t *d, const wchar_t *s, size_t n, size_t dl) { shim_check_capacity(n, dl); return wcsncpy(d, s, n); }
static char *shim_realpath_chk(const char *p, char *r, size_t rl) { shim_check_capacity(PATH_MAX, rl); return realpath(p, r); }
/* Android LP64 mallinfo already consists of the same ten size_t fields.
 * Counters reflect Android's allocator, not an emulated glibc arena. */
_Static_assert(sizeof(struct mallinfo)==10*sizeof(size_t) &&
               offsetof(struct mallinfo,uordblks)==7*sizeof(size_t),"mallinfo2 ABI");
extern int guest_vscan(FILE *,const char *,const char *,va_list,int);
static int shim_vsscanf(const char *s,const char *fmt,va_list ap){return guest_vscan(NULL,s,fmt,ap,0);}
#define GSCAN(name,decl,file,input,c23) static int name decl {va_list ap;va_start(ap,fmt);int n=guest_vscan(file,input,fmt,ap,c23);va_end(ap);return n;}
GSCAN(shim_isoc99_sscanf,(const char*s,const char*fmt,...),NULL,s,0)
GSCAN(shim_isoc23_sscanf,(const char*s,const char*fmt,...),NULL,s,1)
GSCAN(shim_isoc23_fscanf,(FILE*f,const char*fmt,...),f,NULL,1)
GSCAN(shim_isoc99_scanf,(const char*fmt,...),stdin,NULL,0)
#undef GSCAN
static char g_prog_name_buf[] = "amdxc64.so";
static char *g_prog_short_name = g_prog_name_buf;
static char *g_prog_full_name = g_prog_name_buf;

static char g_single_threaded = 0;      /* glibc exports __libc_single_threaded as a data symbol. */
static int shim_fprintf_chk(FILE *f, int flag, const char *fmt, ...) {
    (void)flag;
    va_list ap; va_start(ap, fmt);
    int r = gf_vfprintf(f, fmt, ap);
    va_end(ap);
    return r;
}
static const char *shim_gettext(const char *s) { return s ? s : ""; }
static const char *shim_dgettext(const char *d, const char *s) { (void)d; return s ? s : ""; }
static char *shim_bind_textdomain_codeset(const char *d, const char *c) { (void)d; (void)c; return NULL; }
static char *shim_bindtextdomain(const char *d, const char *c) { (void)d; return (char*)c; }
static void shim_freelocale(void *l) { (void)l; /* private C-locale token */ }
static size_t shim_strftime_l(char *s, size_t n, const char *f, const struct tm *tm, void *l) {
    (void)l; return strftime(s, n, f, tm);
}
static size_t shim_strxfrm_l(char *d, const char *s, size_t n, void *l) { (void)l; return strxfrm(d, s, n); }
static float shim_strtof_l(const char *s, char **e, void *l) { (void)l; return strtof(s, e); }
/* Stable guest-only metadata; no host link_map is exposed. glibc 2.35
 * reserved the last seven words for extensions, including SFrame. */
struct guest_dl_object { uint64_t flags; void *start,*end; struct guest_link_map *link; void *eh; void *reserved[7]; };
static int shim_dl_find_object(void *pc, struct guest_dl_object *res) {
    uintptr_t addr=(uintptr_t)pc;
    for(int i=0;i<atomic_load_explicit(&g_nlibs,memory_order_acquire);i++){
        lib_t *l=&g_libs[i]; uintptr_t base=(uintptr_t)l->base;
        if(addr<base || addr-base>=l->mapsize || !l->phdrs)continue;
        for(int k=0;k<l->phnum;k++){
            const Elf64_Phdr *p=&l->phdrs[k];
            uintptr_t lo=l->link.bias+p->p_vaddr;
            if(p->p_type==PT_LOAD && addr>=lo && addr-lo<p->p_memsz){
                *res=(struct guest_dl_object){0,l->base,(void*)(base+l->mapsize),&l->link,l->eh_hdr,{0}};
                return 0;
            }
        }
    }
    return -1; /* unknown/host object: keep existing unwinder fallback */
}
static void dump_stack(unsigned long rsp, int max);
static void *find_symbol_in(lib_t *l, const char *name);
static const char *mesa_dir(void);
static void shim_stack_chk_fail(void) {
    void *ra = __builtin_return_address(0);
    Dl_info di; memset(&di, 0, sizeof di);
    dladdr(ra, &di);
    fprintf(stderr, "\n[stack-chk] canary broken, detected in %s+0x%lx (ra=%p)\n",
            di.dli_fname ? di.dli_fname : "?", di.dli_fbase ? (unsigned long)ra - (unsigned long)di.dli_fbase : 0, ra);
    dump_stack((unsigned long)__builtin_frame_address(0), 20);
    abort();
}
long shim_weak_stub(void) {
    void *ra = __builtin_return_address(0);
    Dl_info di; memset(&di, 0, sizeof di);
    dladdr(ra, &di);
    fprintf(stderr, "  [weak-stub] called from %s+0x%lx\n",
            di.dli_fname ? di.dli_fname : "?", di.dli_fbase ? (unsigned long)ra - (unsigned long)di.dli_fbase : 0);
    return 0;
}
static char *shim_secure_getenv(const char *n) { return getenv(n); }
/* Guest locale masks use glibc's encoding. The shim represents its locale with an opaque
 * handle. */
static char g_locale_sentinel;
static void *shim_locale_dl(const char *sym, void *a, void *b, void *c) {
    (void)sym; (void)a; (void)b; (void)c;
    return &g_locale_sentinel;
}
static void *shim_newlocale(void *a, void *b, void *c) { return shim_locale_dl("newlocale", a, b, c); }
static void *shim_duplocale(void *l) { (void)l; return &g_locale_sentinel; }
static _Thread_local void *g_guest_locale;
static void *shim_uselocale(void *loc) {
    void *old=g_guest_locale?g_guest_locale:(void*)-1; /* LC_GLOBAL_LOCALE */
    if(loc)g_guest_locale=loc;
    return old;
}
static double shim_strtod_l(const char *s, char **e, void *loc) { (void)loc; return strtod(s, e); }
#include "guest-int.h"
static long shim_strtol_l(const char *s, char **e, int base, void *loc) { (void)loc; return gi_strtol(s, e, base); }
static unsigned long shim_strtoul_l(const char *s, char **e, int base, void *loc) { (void)loc; return gi_strtoul(s, e, base); }
/* The opaque guest locale selects C/POSIX. Bionic's wctype routines create and
 * consume the descriptors using their native ABI. */
static unsigned long guest_wctype_l(const char *name, void *loc) { (void)loc; return wctype(name); }
static int guest_iswctype_l(wint_t c, unsigned long desc, void *loc) {
    (void)loc; return desc && c < 128 && iswctype(c,(wctype_t)desc);
}
static wint_t guest_towupper_l(wint_t c, void *loc) { (void)loc; return c>='a'&&c<='z'?c-32:c; }
static wint_t guest_towlower_l(wint_t c, void *loc) { (void)loc; return c>='A'&&c<='Z'?c+32:c; }
static size_t guest_wcsxfrm_l(wchar_t *d,const wchar_t *s,size_t n,void *loc) {
    (void)loc; size_t k=wcslen(s);
    if(n) wmemcpy(d,s,k<n?k+1:n);
    return k;
}
static size_t guest_wcsftime_l(wchar_t *d,size_t n,const wchar_t *fmt,const struct tm *t,void *loc) {
    (void)loc; return wcsftime(d,n,fmt,t);
}
#define G_WCLASS(fn) static int gc_##fn(wint_t c,void *loc){(void)loc;return c<128 && fn(c);}
G_WCLASS(iswalpha) G_WCLASS(iswblank) G_WCLASS(iswcntrl) G_WCLASS(iswdigit)
G_WCLASS(iswlower) G_WCLASS(iswprint) G_WCLASS(iswpunct) G_WCLASS(iswspace)
G_WCLASS(iswupper) G_WCLASS(iswxdigit) G_WCLASS(iswalnum) G_WCLASS(iswgraph)
#undef G_WCLASS
#define G_CLASS(fn) static int gc_##fn(int c,void *loc){(void)loc;return (unsigned)c<128 && fn(c);}
G_CLASS(isdigit) G_CLASS(islower) G_CLASS(isupper) G_CLASS(isxdigit)
#undef G_CLASS
static int gc_tolower(int c,void *loc){(void)loc;return c>='A'&&c<='Z'?c+32:c;}
static int gc_toupper(int c,void *loc){(void)loc;return c>='a'&&c<='z'?c-32:c;}
static size_t shim_mbsrtowcs_chk(wchar_t *d, const char **s, size_t n, mbstate_t *st, size_t dl) { shim_check_capacity(n, dl); return mbsrtowcs(d, s, n, st); }
static wchar_t *shim_wmemcpy_chk(wchar_t *d, const wchar_t *s, size_t n, size_t dl) { shim_check_capacity(n, dl); return wmemcpy(d, s, n); }
static wchar_t *shim_wmemset_chk(wchar_t *d, wchar_t c, size_t n, size_t dl) { shim_check_capacity(n, dl); return wmemset(d, c, n); }
static int shim_wcscoll_l(const wchar_t *a, const wchar_t *b, void *l) { (void)l; return wcscmp(a, b); }
static int shim_strcoll_l(const char *a, const char *b, void *l) { (void)l; return strcmp(a, b); }

/* Expose manually mapped program headers to unwinders that enumerate modules through
 * dl_iterate_phdr. */
struct dl_phdr_info {
    Elf64_Addr dlpi_addr;
    const char *dlpi_name;
    const Elf64_Phdr *dlpi_phdr;
    Elf64_Half dlpi_phnum;
    unsigned long long dlpi_adds;
    unsigned long long dlpi_subs;
};
typedef int (*dl_iterate_cb_t)(struct dl_phdr_info *, size_t, void *);
struct iter_ctx { dl_iterate_cb_t cb; void *data; };
static int iter_wrapper(struct dl_phdr_info *info, size_t sz, void *data) {
    struct iter_ctx *c = (struct iter_ctx *)data;
    return c->cb(info, sz, c->data);
}
static int shim_dl_iterate_phdr(dl_iterate_cb_t cb, void *data) {
    static int (*real)(dl_iterate_cb_t, void *);
    if (!real) real = (int (*)(dl_iterate_cb_t, void *))dlsym(RTLD_DEFAULT, "dl_iterate_phdr");
    struct iter_ctx c;
    c.cb = cb; c.data = data;
    if (real) {
        int r = real(iter_wrapper, &c);
        if (r) return r;
    }
    { const char *np = getenv("NO_PHDR_INJECT"); if (np && *np && *np != '0') return 0; }
    for (int i = 0; i < g_nlibs; i++) {
        lib_t *l = &g_libs[i];
        if (!l->eh_hdr || !l->phdrs || !l->phnum) continue;
        struct dl_phdr_info info;
        memset(&info, 0, sizeof info);
        info.dlpi_addr = (Elf64_Addr)((char *)l->base - l->minv);
        info.dlpi_name = l->name;
        info.dlpi_phdr = l->phdrs;
        info.dlpi_phnum = (Elf64_Half)l->phnum;
        int r = cb(&info, sizeof info, data);
        if (r) return r;
    }
    return 0;
}

static int shim_vasprintf_chk(char **strp, int flag, const char *fmt, va_list ap) {
    (void)flag;
    return gf_vasprintf(strp, fmt, ap);
}
static int shim_asprintf_chk(char **strp, int flag, const char *fmt, ...) {
    va_list ap; va_start(ap, fmt);
    int r = shim_vasprintf_chk(strp, flag, fmt, ap);
    va_end(ap);
    return r;
}
static void shim_syslog_chk(int pri, int flag, const char *fmt, ...) {
    (void)flag; (void)pri;
    va_list ap; va_start(ap, fmt);
    gf_vfprintf(stderr, fmt, ap);
    va_end(ap);
}
static void shim_abort(void);

static int (*g_logw)(int, const char *, const char *);
static int ap_str(char *b, int n, const char *s);
static int ap_hex(char *b, int n, unsigned long v);
static long shim_sysconf_compat(int name) {
    /* x86-64 glibc _SC values are part of the guest ABI, not bionic IDs.
     * Translate common names from <unistd.h> on both sides. */
    switch (name) {
    case 0: return sysconf(_SC_ARG_MAX);
    case 1: return sysconf(_SC_CHILD_MAX);
    case 2: return sysconf(_SC_CLK_TCK);
    case 3: return sysconf(_SC_NGROUPS_MAX);
    case 4: return sysconf(_SC_OPEN_MAX);
    case 5: return sysconf(_SC_STREAM_MAX);
    case 6: return sysconf(_SC_TZNAME_MAX);
    case 7: return sysconf(_SC_JOB_CONTROL);
    case 8: return sysconf(_SC_SAVED_IDS);
    case 9: return sysconf(_SC_REALTIME_SIGNALS);
    case 10: return sysconf(_SC_PRIORITY_SCHEDULING);
    case 11: return sysconf(_SC_TIMERS);
    case 12: return sysconf(_SC_ASYNCHRONOUS_IO);
    case 13: return sysconf(_SC_PRIORITIZED_IO);
    case 14: return sysconf(_SC_SYNCHRONIZED_IO);
    case 15: return sysconf(_SC_FSYNC);
    case 16: return sysconf(_SC_MAPPED_FILES);
    case 17: return sysconf(_SC_MEMLOCK);
    case 18: return sysconf(_SC_MEMLOCK_RANGE);
    case 19: return sysconf(_SC_MEMORY_PROTECTION);
    case 20: return sysconf(_SC_MESSAGE_PASSING);
    case 21: return sysconf(_SC_SEMAPHORES);
    case 22: return sysconf(_SC_SHARED_MEMORY_OBJECTS);
    case 23: return sysconf(_SC_AIO_LISTIO_MAX);
    case 24: return sysconf(_SC_AIO_MAX);
    case 25: return sysconf(_SC_AIO_PRIO_DELTA_MAX);
    case 26: return sysconf(_SC_DELAYTIMER_MAX);
    case 27: return sysconf(_SC_MQ_OPEN_MAX);
    case 28: return sysconf(_SC_MQ_PRIO_MAX);
    case 29: return sysconf(_SC_VERSION);
    case 30: return sysconf(_SC_PAGESIZE);
    case 31: return sysconf(_SC_RTSIG_MAX);
    case 32: return sysconf(_SC_SEM_NSEMS_MAX);
    case 33: return sysconf(_SC_SEM_VALUE_MAX);
    case 34: return sysconf(_SC_SIGQUEUE_MAX);
    case 35: return sysconf(_SC_TIMER_MAX);
    case 36: return sysconf(_SC_BC_BASE_MAX);
    case 37: return sysconf(_SC_BC_DIM_MAX);
    case 38: return sysconf(_SC_BC_SCALE_MAX);
    case 39: return sysconf(_SC_BC_STRING_MAX);
    case 40: return sysconf(_SC_COLL_WEIGHTS_MAX);
    case 42: return sysconf(_SC_EXPR_NEST_MAX);
    case 43: return sysconf(_SC_LINE_MAX);
    case 44: return sysconf(_SC_RE_DUP_MAX);
    case 46: return sysconf(_SC_2_VERSION);
    case 47: return sysconf(_SC_2_C_BIND);
    case 48: return sysconf(_SC_2_C_DEV);
    case 49: return sysconf(_SC_2_FORT_DEV);
    case 50: return sysconf(_SC_2_FORT_RUN);
    case 51: return sysconf(_SC_2_SW_DEV);
    case 52: return sysconf(_SC_2_LOCALEDEF);
    case 60: return sysconf(_SC_IOV_MAX);
    case 67: return sysconf(_SC_THREADS);
    case 68: return sysconf(_SC_THREAD_SAFE_FUNCTIONS);
    case 69: return sysconf(_SC_GETGR_R_SIZE_MAX);
    case 70: return sysconf(_SC_GETPW_R_SIZE_MAX);
    case 71: return sysconf(_SC_LOGIN_NAME_MAX);
    case 72: return sysconf(_SC_TTY_NAME_MAX);
    case 73: return sysconf(_SC_THREAD_DESTRUCTOR_ITERATIONS);
    case 74: return sysconf(_SC_THREAD_KEYS_MAX);
    case 75: return sysconf(_SC_THREAD_STACK_MIN);
    case 76: return sysconf(_SC_THREAD_THREADS_MAX);
    case 77: return sysconf(_SC_THREAD_ATTR_STACKADDR);
    case 78: return sysconf(_SC_THREAD_ATTR_STACKSIZE);
    case 79: return sysconf(_SC_THREAD_PRIORITY_SCHEDULING);
    case 80: return sysconf(_SC_THREAD_PRIO_INHERIT);
    case 81: return sysconf(_SC_THREAD_PRIO_PROTECT);
    case 82: return sysconf(_SC_THREAD_PROCESS_SHARED);
    case 83: return sysconf(_SC_NPROCESSORS_CONF);
    case 84: return sysconf(_SC_NPROCESSORS_ONLN);
    case 85: return sysconf(_SC_PHYS_PAGES);
    case 86: return sysconf(_SC_AVPHYS_PAGES);
    case 87: return sysconf(_SC_ATEXIT_MAX);
    case 88: return sysconf(_SC_PASS_MAX);
    case 89: return sysconf(_SC_XOPEN_VERSION);
    case 90: return sysconf(_SC_XOPEN_XCU_VERSION);
    case 91: return sysconf(_SC_XOPEN_UNIX);
    case 92: return sysconf(_SC_XOPEN_CRYPT);
    case 93: return sysconf(_SC_XOPEN_ENH_I18N);
    case 94: return sysconf(_SC_XOPEN_SHM);
    case 95: return sysconf(_SC_2_CHAR_TERM);
    case 96: return sysconf(_SC_2_C_VERSION);
    case 97: return sysconf(_SC_2_UPE);
    case 125: return sysconf(_SC_XBS5_ILP32_OFF32);
    case 126: return sysconf(_SC_XBS5_ILP32_OFFBIG);
    case 127: return sysconf(_SC_XBS5_LP64_OFF64);
    case 128: return sysconf(_SC_XBS5_LPBIG_OFFBIG);
    case 129: return sysconf(_SC_XOPEN_LEGACY);
    case 130: return sysconf(_SC_XOPEN_REALTIME);
    case 131: return sysconf(_SC_XOPEN_REALTIME_THREADS);
    case 132: return sysconf(_SC_ADVISORY_INFO);
    case 133: return sysconf(_SC_BARRIERS);
    case 137: return sysconf(_SC_CLOCK_SELECTION);
    case 138: return sysconf(_SC_CPUTIME);
    case 139: return sysconf(_SC_THREAD_CPUTIME);
    case 149: return sysconf(_SC_MONOTONIC_CLOCK);
    case 153: return sysconf(_SC_READER_WRITER_LOCKS);
    case 154: return sysconf(_SC_SPIN_LOCKS);
    case 155: return sysconf(_SC_REGEXP);
    case 157: return sysconf(_SC_SHELL);
    case 159: return sysconf(_SC_SPAWN);
    case 160: return sysconf(_SC_SPORADIC_SERVER);
    case 161: return sysconf(_SC_THREAD_SPORADIC_SERVER);
    case 164: return sysconf(_SC_TIMEOUTS);
    case 165: return sysconf(_SC_TYPED_MEMORY_OBJECTS);
    case 168: return sysconf(_SC_2_PBS);
    case 169: return sysconf(_SC_2_PBS_ACCOUNTING);
    case 170: return sysconf(_SC_2_PBS_LOCATE);
    case 171: return sysconf(_SC_2_PBS_MESSAGE);
    case 172: return sysconf(_SC_2_PBS_TRACK);
    case 173: return sysconf(_SC_SYMLOOP_MAX);
    case 175: return sysconf(_SC_2_PBS_CHECKPOINT);
    case 180: return sysconf(_SC_HOST_NAME_MAX);
    case 181: return sysconf(_SC_TRACE);
    case 182: return sysconf(_SC_TRACE_EVENT_FILTER);
    case 183: return sysconf(_SC_TRACE_INHERIT);
    case 184: return sysconf(_SC_TRACE_LOG);
    case 185: return sysconf(_SC_LEVEL1_ICACHE_SIZE);
    case 186: return sysconf(_SC_LEVEL1_ICACHE_ASSOC);
    case 187: return sysconf(_SC_LEVEL1_ICACHE_LINESIZE);
    case 188: return sysconf(_SC_LEVEL1_DCACHE_SIZE);
    case 189: return sysconf(_SC_LEVEL1_DCACHE_ASSOC);
    case 190: return sysconf(_SC_LEVEL1_DCACHE_LINESIZE);
    case 191: return sysconf(_SC_LEVEL2_CACHE_SIZE);
    case 192: return sysconf(_SC_LEVEL2_CACHE_ASSOC);
    case 193: return sysconf(_SC_LEVEL2_CACHE_LINESIZE);
    case 194: return sysconf(_SC_LEVEL3_CACHE_SIZE);
    case 195: return sysconf(_SC_LEVEL3_CACHE_ASSOC);
    case 196: return sysconf(_SC_LEVEL3_CACHE_LINESIZE);
    case 197: return sysconf(_SC_LEVEL4_CACHE_SIZE);
    case 198: return sysconf(_SC_LEVEL4_CACHE_ASSOC);
    case 199: return sysconf(_SC_LEVEL4_CACHE_LINESIZE);
    case 235: return sysconf(_SC_IPV6);
    case 236: return sysconf(_SC_RAW_SOCKETS);
    case 237: return sysconf(_SC_V7_ILP32_OFF32);
    case 238: return sysconf(_SC_V7_ILP32_OFFBIG);
    case 239: return sysconf(_SC_V7_LP64_OFF64);
    case 240: return sysconf(_SC_V7_LPBIG_OFFBIG);
    case 241: return sysconf(_SC_SS_REPL_MAX);
    case 242: return sysconf(_SC_TRACE_EVENT_NAME_MAX);
    case 243: return sysconf(_SC_TRACE_NAME_MAX);
    case 244: return sysconf(_SC_TRACE_SYS_MAX);
    case 245: return sysconf(_SC_TRACE_USER_EVENT_MAX);
    case 246: return sysconf(_SC_XOPEN_STREAMS);
    case 247: return sysconf(_SC_THREAD_ROBUST_PRIO_INHERIT);
    case 248: return sysconf(_SC_THREAD_ROBUST_PRIO_PROTECT);
    default: errno = EINVAL; return -1;
    }
}
extern int host_posix_strerror(int, char *, size_t) __asm__("strerror_r");
#include "guest-libc.h"

/* glibc's fortified FD_SET helper returns the word index, not the bit. */
/* Export the addresses of the guest x87 routines; bionic and glibc use different long-double ABIs. */
extern const char addr_strtold[] __asm__("guest_strtold");
extern const char addr_wcstold[] __asm__("guest_wcstold");
extern const char addr_strtold_l[] __asm__("guest_strtold_l");
extern const char addr_wcstold_l[] __asm__("guest_wcstold_l");
extern const char addr_frexpl[] __asm__("guest_frexpl");
extern int libucontext_getcontext(void *);
extern int libucontext_swapcontext(void *, const void *);
extern int libucontext_setcontext(const void *);
extern void libucontext_makecontext(void *, void (*)(void), int, ...);
static long guest_fdelt_chk(long fd) {
    _Static_assert(sizeof(unsigned long)==8 && FD_SETSIZE==1024,"x86-64 fd_set ABI");
    if ((unsigned long)fd >= FD_SETSIZE) abort();
    return fd / (8*sizeof(unsigned long));
}
static void *shim_lookup(const char *nm) {
    if (!nm) return NULL;
    void *guest = guest_libc_lookup(nm);
    if (guest) return guest;
    if (!strcmp(nm,"__fdelt_chk")) return (void*)guest_fdelt_chk;
    if (!strcmp(nm,"strtold")) return (void*)addr_strtold;
    if (!strcmp(nm,"wcstold")) return (void*)addr_wcstold;
    if (!strcmp(nm,"strtold_l") || !strcmp(nm,"__strtold_l")) return (void*)addr_strtold_l;
    if (!strcmp(nm,"wcstold_l") || !strcmp(nm,"__wcstold_l")) return (void*)addr_wcstold_l;
    if (!strcmp(nm,"frexpl")) return (void*)addr_frexpl;
    if (!strcmp(nm,"snprintf")) return (void*)gf_snprintf;
    if (!strcmp(nm,"sprintf")) return (void*)gf_sprintf;
    if (!strcmp(nm,"swprintf")) return (void*)gf_swprintf;
    if (!strcmp(nm,"vsnprintf")) return (void*)gf_vsnprintf;
    if (!strcmp(nm,"vsprintf")) return (void*)gf_vsprintf;
    if (!strcmp(nm,"vasprintf")) return (void*)gf_vasprintf;
    if (!strcmp(nm,"vfprintf")) return (void*)gf_vfprintf;
    if (!strcmp(nm,"__vsnprintf_chk")) return (void*)gf_vsnprintf_chk;
    if (!strcmp(nm,"__snprintf_chk")) return (void*)gf_snprintf_chk;
    if (!strcmp(nm,"__sprintf_chk")) return (void*)gf_sprintf_chk;
    if (!strcmp(nm,"vswprintf")) return (void*)gf_vswprintf;
    if (!strcmp(nm,"asprintf")) return (void*)gf_asprintf;
    if (!strcmp(nm,"printf")) return (void*)gf_printf;
    if (!strcmp(nm,"vprintf")) return (void*)gf_vprintf;
    if (!strcmp(nm,"__swprintf_chk")) return (void*)gf_swprintf_chk;
    if (!strcmp(nm,"__vsprintf_chk")) return (void*)gf_vsprintf_chk;
    if (!strcmp(nm,"getcontext")) return (void*)libucontext_getcontext;
    if (!strcmp(nm,"setcontext")) return (void*)libucontext_setcontext;
    if (!strcmp(nm,"makecontext")) return (void*)libucontext_makecontext;
    if (!strcmp(nm,"swapcontext")) return (void*)libucontext_swapcontext;
    if (!strcmp(nm,"__xpg_strerror_r")) return (void*)host_posix_strerror;
    if (!strcmp(nm,"syscall")) return (void*)syscall;
    if (!strcmp(nm,"sysconf")) return (void*)shim_sysconf_compat;
    if (!strcmp(nm,"memcpy")) return (void*)shim_memcpy;
    if (!strcmp(nm,"memset")) return (void*)shim_memset;
    if (!strcmp(nm,"memmove")) return (void*)shim_memmove;
    if (!strcmp(nm,"__memset_chk")) return (void*)__memset_chk;
    if (!strcmp(nm,"__cxa_atexit")) return (void*)shim_cxa_atexit;
    if (!strcmp(nm,"__cxa_finalize")) return (void*)shim_cxa_finalize;
    if (!strcmp(nm,"__cxa_thread_atexit_impl")) return (void*)shim_cxa_thread_atexit_impl;
    if (!strcmp(nm,"__cxa_thread_atexit")) return (void*)shim_cxa_thread_atexit_impl;
    if (!strcmp(nm,"__errno_location")) return (void*)shim_errno;
    if (!strcmp(nm,"bcmp")) return (void*)shim_bcmp;
    if (!strcmp(nm,"__assert_fail")) return (void*)shim_assert_fail;
    if (!strcmp(nm,"__tls_get_addr")) return (void*)shim_tls_get_addr;
    if (!strcmp(nm,"ioctl")) return (void*)(int (*)(int,int,...))ioctl;
    if (!strcmp(nm,"ceil")) return (void*)ceil;
    if (!strcmp(nm,"ceilf")) return (void*)ceilf;
    if (!strcmp(nm,"log2")) return (void*)log2;
    if (!strcmp(nm,"dlopen")) return (void*)shim_dlopen;
    if (!strcmp(nm,"dlsym")) return (void*)shim_dlsym;
    if (!strcmp(nm,"dlclose")) return (void*)shim_dlclose;
    if (!strcmp(nm,"dl_iterate_phdr")) return (void*)shim_dl_iterate_phdr;
    if (!strcmp(nm,"pthread_once")) return (void*)shim_pthread_once;
    if (!strcmp(nm,"call_once")) return (void*)shim_call_once;
    if (!strcmp(nm,"__call_once")) return (void*)shim_call_once;
    if (!strcmp(nm,"abort")) return (void*)shim_abort;
    if (!strcmp(nm,"fprintf")) return (void*)shim_fprintf;
    if (!strcmp(nm,"fwrite")) return (void*)fwrite;
    if (!strcmp(nm,"secure_getenv")) return (void*)shim_secure_getenv;
    if (!strcmp(nm,"__newlocale")) return (void*)shim_newlocale;
    if (!strcmp(nm,"newlocale")) return (void*)shim_newlocale;
    if (!strcmp(nm,"__uselocale") || !strcmp(nm,"uselocale")) return (void*)shim_uselocale;
    if (!strcmp(nm,"__freelocale") || !strcmp(nm,"freelocale")) return (void*)shim_freelocale;
    if (!strcmp(nm,"__strtod_l") || !strcmp(nm,"strtod_l")) return (void*)shim_strtod_l;
    if (!strcmp(nm,"__strtol_l") || !strcmp(nm,"strtol_l")) return (void*)shim_strtol_l;
    if (!strcmp(nm,"__strtoul_l") || !strcmp(nm,"strtoul_l")) return (void*)shim_strtoul_l;
    if (!strcmp(nm,"strtol")) return (void*)gi_strtol;
    if (!strcmp(nm,"strtoll")) return (void*)gi_strtoll;
    if (!strcmp(nm,"strtoul")) return (void*)gi_strtoul;
    if (!strcmp(nm,"strtoull")) return (void*)gi_strtoull;
    if (!strcmp(nm,"wcstol")) return (void*)gi_wcstol;
    if (!strcmp(nm,"wcstoll")) return (void*)gi_wcstoll;
    if (!strcmp(nm,"wcstoul")) return (void*)gi_wcstoul;
    if (!strcmp(nm,"wcstoull")) return (void*)gi_wcstoull;
    if (!strcmp(nm,"__isoc23_strtoul")) return (void*)strtoul;
    if (!strcmp(nm,"__isoc23_strtol")) return (void*)strtol;
    if (!strcmp(nm,"__isoc23_strtoll")) return (void*)strtoll;
    if (!strcmp(nm,"__isoc23_strtoull")) return (void*)strtoull;
    if (!strcmp(nm,"__isoc23_fscanf")) return (void*)shim_isoc23_fscanf;
    if (!strcmp(nm,"fcntl64")) return (void*)fcntl;
    if (!strcmp(nm,"__asprintf_chk")) return (void*)shim_asprintf_chk;
    if (!strcmp(nm,"__vasprintf_chk")) return (void*)shim_vasprintf_chk;
    if (!strcmp(nm,"__syslog_chk")) return (void*)shim_syslog_chk;
    if (!strcmp(nm,"__getdelim")) return (void*)getdelim;
    if (!strcmp(nm,"__mbsrtowcs_chk")) return (void*)shim_mbsrtowcs_chk;
    if (!strcmp(nm,"__wmemcpy_chk")) return (void*)shim_wmemcpy_chk;
    if (!strcmp(nm,"__wmemset_chk")) return (void*)shim_wmemset_chk;
    if (!strcmp(nm,"__wcscoll_l") || !strcmp(nm,"wcscoll_l")) return (void*)shim_wcscoll_l;
    if (!strcmp(nm,"__strcoll_l") || !strcmp(nm,"strcoll_l")) return (void*)shim_strcoll_l;
    if (!strcmp(nm,"__towupper_l") || !strcmp(nm,"towupper_l")) return (void*)guest_towupper_l;
    if (!strcmp(nm,"__towlower_l") || !strcmp(nm,"towlower_l")) return (void*)guest_towlower_l;
#define G_CLASS_MAP(fn) if(!strcmp(nm,#fn "_l"))return (void*)gc_##fn
    G_CLASS_MAP(iswalpha); G_CLASS_MAP(iswblank); G_CLASS_MAP(iswcntrl); G_CLASS_MAP(iswdigit);
    G_CLASS_MAP(iswlower); G_CLASS_MAP(iswprint); G_CLASS_MAP(iswpunct); G_CLASS_MAP(iswspace);
    G_CLASS_MAP(iswupper); G_CLASS_MAP(iswxdigit); G_CLASS_MAP(iswalnum); G_CLASS_MAP(iswgraph);
    G_CLASS_MAP(isdigit); G_CLASS_MAP(islower); G_CLASS_MAP(isupper); G_CLASS_MAP(isxdigit);
    G_CLASS_MAP(tolower); G_CLASS_MAP(toupper);
#undef G_CLASS_MAP
    if (!strcmp(nm,"__wctype_l") || !strcmp(nm,"wctype_l")) return (void*)guest_wctype_l;
    if (!strcmp(nm,"__iswctype_l") || !strcmp(nm,"iswctype_l")) return (void*)guest_iswctype_l;
    if (!strcmp(nm,"__wcsxfrm_l") || !strcmp(nm,"wcsxfrm_l")) return (void*)guest_wcsxfrm_l;
    if (!strcmp(nm,"__wcsftime_l") || !strcmp(nm,"wcsftime_l")) return (void*)guest_wcsftime_l;
    if (!strcmp(nm,"bind_textdomain_codeset")) return (void*)shim_bind_textdomain_codeset;
    if (!strcmp(nm,"__libc_single_threaded")) return (void*)&g_single_threaded;
    if (!strcmp(nm,"__fprintf_chk")) return (void*)shim_fprintf_chk;
    if (!strcmp(nm,"gettext")) return (void*)shim_gettext;
    if (!strcmp(nm,"dgettext")) return (void*)shim_dgettext;
    if (!strcmp(nm,"bindtextdomain")) return (void*)shim_bindtextdomain;
    if (!strcmp(nm,"__duplocale") || !strcmp(nm,"duplocale")) return (void*)shim_duplocale;
    if (!strcmp(nm,"__strftime_l") || !strcmp(nm,"strftime_l")) return (void*)shim_strftime_l;
    if (!strcmp(nm,"__strxfrm_l") || !strcmp(nm,"strxfrm_l")) return (void*)shim_strxfrm_l;
    if (!strcmp(nm,"__strtof_l") || !strcmp(nm,"strtof_l")) return (void*)shim_strtof_l;
    if (!strcmp(nm,"_dl_find_object")) return (void*)shim_dl_find_object;
    if (!strcmp(nm,"pthread_mutex_lock")) return (void*)shim_mutex_lock;
    if (!strcmp(nm,"pthread_mutex_trylock")) return (void*)shim_mutex_trylock;
    if (!strcmp(nm,"pthread_mutex_unlock")) return (void*)shim_mutex_unlock;
    if (!strcmp(nm,"pthread_mutex_init")) return (void*)shim_mutex_init;
    if (!strcmp(nm,"pthread_mutex_destroy")) return (void*)shim_mutex_destroy;
    if (!strcmp(nm,"pthread_mutexattr_init")) return (void*)shim_mutexattr_init;
    if (!strcmp(nm,"pthread_mutexattr_destroy")) return (void*)shim_mutexattr_destroy;
    if (!strcmp(nm,"pthread_mutexattr_settype")) return (void*)shim_mutexattr_settype;
    if (!strcmp(nm,"pthread_mutexattr_gettype")) return (void*)shim_mutexattr_gettype;
    if (!strcmp(nm,"pthread_condattr_init")) return (void*)shim_condattr_init;
    if (!strcmp(nm,"pthread_condattr_destroy")) return (void*)shim_condattr_destroy;
    if (!strcmp(nm,"pthread_condattr_setclock")) return (void*)shim_condattr_setclock;
    if (!strcmp(nm,"pthread_condattr_getclock")) return (void*)shim_condattr_getclock;
    if (!strcmp(nm,"pthread_cond_init")) return (void*)shim_cond_init;
    if (!strcmp(nm,"pthread_cond_destroy")) return (void*)shim_cond_destroy;
    if (!strcmp(nm,"pthread_cond_signal")) return (void*)shim_cond_signal;
    if (!strcmp(nm,"pthread_cond_broadcast")) return (void*)shim_cond_broadcast;
    if (!strcmp(nm,"pthread_cond_wait")) return (void*)shim_cond_wait;
    if (!strcmp(nm,"pthread_cond_timedwait")) return (void*)shim_cond_timedwait;
    if (!strcmp(nm,"__ctype_b_loc")) return (void*)shim_ctype_b_loc;
    if (!strcmp(nm,"__ctype_tolower_loc")) return (void*)shim_ctype_tolower_loc;
    if (!strcmp(nm,"__ctype_toupper_loc")) return (void*)shim_ctype_toupper_loc;
    if (!strcmp(nm,"__xpg_basename")) return (void*)shim_xpg_basename;
    if (!strcmp(nm,"__printf_chk")) return (void*)shim_printf_chk;
    if (!strcmp(nm,"__vfprintf_chk")) return (void*)shim_vfprintf_chk;
    if (!strcmp(nm,"__vswprintf_chk")) return (void*)shim_vswprintf_chk;
    /* A returns-twice save must capture the guest caller, not a C wrapper. */
    if (!strcmp(nm,"__sigsetjmp")) return (void*)sigsetjmp;
    if (!strcmp(nm,"__longjmp_chk")) return (void*)shim_longjmp_chk;
    if (!strcmp(nm,"__mbstowcs_chk")) return (void*)shim_mbstowcs_chk;
    if (!strcmp(nm,"__wcsncpy_chk")) return (void*)shim_wcsncpy_chk;
    if (!strcmp(nm,"__realpath_chk")) return (void*)shim_realpath_chk;
    if (!strcmp(nm,"mallinfo2")) return (void*)mallinfo;
    if (!strcmp(nm,"vsscanf") || !strcmp(nm,"__isoc99_vsscanf")) return (void*)shim_vsscanf;
    if (!strcmp(nm,"sscanf") || !strcmp(nm,"__isoc99_sscanf")) return (void*)shim_isoc99_sscanf;
    if (!strcmp(nm,"__isoc99_scanf")) return (void*)shim_isoc99_scanf;
    if (!strcmp(nm,"__isoc23_sscanf")) return (void*)shim_isoc23_sscanf;
    if (!strcmp(nm,"__stack_chk_fail")) return (void*)shim_stack_chk_fail;
    if (!strcmp(nm,"__stack_chk_fail_local")) return (void*)shim_stack_chk_fail;
    if (!strcmp(nm,"program_invocation_short_name")) return (void*)&g_prog_short_name;
    if (!strcmp(nm,"program_invocation_name")) return (void*)&g_prog_full_name;
    return NULL;
}

/* ---------- fault handler ---------- */
static volatile int g_phase;
static volatile const char *g_phase_text = "?";
static int mem_readable(unsigned long p) {
    FILE *f = fopen("/proc/self/maps", "r");
    if (!f) return 0;
    char line[512]; unsigned long a, b; int ok = 0;
    while (fgets(line, sizeof line, f)) {
        if (sscanf(line, "%lx-%lx", &a, &b) == 2 && p >= a && p < b) {
            ok = strstr(line, " r") != NULL;
            break;
        }
    }
    fclose(f);
    return ok;
}

static void dump_stack(unsigned long rsp, int max) {
    fprintf(stderr, "  --- top of stack (rsp[0] is the faulting call's return address) ---\n");
    for (int i = 0; i < 8; i++) {
        if (!mem_readable(rsp + i * 8)) break;
        unsigned long v = *(unsigned long *)(rsp + i * 8);
        Dl_info di; memset(&di, 0, sizeof di);
        if (dladdr((void*)v, &di) && di.dli_fname) {
            const char *nm = strrchr(di.dli_fname, '/');
            fprintf(stderr, "  rsp[%d] = %p  %s+0x%lx\n", i, (void*)v, nm ? nm + 1 : di.dli_fname,
                    (unsigned long)v - (unsigned long)di.dli_fbase);
        } else {
            fprintf(stderr, "  rsp[%d] = %p\n", i, (void*)v);
        }
    }
    fprintf(stderr, "  --- stack scan (returns into loaded modules) ---\n");
    unsigned long *p = (unsigned long *)rsp;
    int shown = 0;
    for (int i = 0; i < 16384 && shown < max; i++) {
        if (!mem_readable((unsigned long)&p[i])) break;
        unsigned long v = p[i];
        if (v < 0x100000) continue;
        Dl_info di; memset(&di, 0, sizeof di);
        if (dladdr((void*)v, &di) && di.dli_fname) {
            const char *nm = strrchr(di.dli_fname, '/');
            fprintf(stderr, "  [%4d] %p  %s+0x%lx\n", i, (void*)v, nm ? nm + 1 : di.dli_fname,
                    (unsigned long)v - (unsigned long)di.dli_fbase);
            shown++;
        }
    }
}

static void fmt_addr(unsigned long v, char *buf, size_t n) {
    for (int k = 0; k < g_nlibs; k++) {
        unsigned long b = (unsigned long)g_libs[k].base;
        if (v >= b && v < b + g_libs[k].mapsize) {
            const char *nm = strrchr(g_libs[k].name, '/');
            snprintf(buf, n, "%s+0x%lx", nm ? nm + 1 : g_libs[k].name, v - b);
            return;
        }
    }
    Dl_info di; memset(&di, 0, sizeof di);
    if (dladdr((void *)v, &di) && di.dli_fname && di.dli_fbase) {
        const char *nm = strrchr(di.dli_fname, '/');
        snprintf(buf, n, "%s+0x%lx", nm ? nm + 1 : di.dli_fname, v - (unsigned long)di.dli_fbase);
        return;
    }
    buf[0] = 0;
}

static void dump_stack_all(unsigned long rsp, int max) {
    fprintf(stderr, "  --- stack scan from %p ---\n", (void *)rsp);
    unsigned long *p = (unsigned long *)rsp;
    int shown = 0;
    for (int i = 0; i < 20000; i++) {
        if (!mem_readable((unsigned long)&p[i])) break;
        unsigned long v = p[i];
        char nm[160];
        fmt_addr(v, nm, sizeof nm);
        if (nm[0] && shown < max) {
            fprintf(stderr, "  [%5d] %016lx  %s\n", i, v, nm);
            shown++;
            continue;
        }
        if ((v >> 32) == 0) {
            unsigned long hi = (v >> 16) & 0xffff;
            if (hi == 0x8007 || hi == 0x887a || hi == 0xc000 || hi == 0x8899 || hi == 0x887b || hi == 0x8000)
                fprintf(stderr, "  [%5d] %016lx  <-- HRESULT/NTSTATUS? 0x%08lx\n", i, v, v);
        }
    }
}

static inline unsigned long read_rsp(void) {
    unsigned long r;
    __asm__ __volatile__("movq %%rsp, %0" : "=r"(r));
    return r;
}

static void shim_abort(void) {
    fprintf(stderr, "\n[abort] abort() called\n");
    dump_stack_all(read_rsp(), 60);
    fflush(stderr);
    _exit(134);
}

static int wr_hex(char *b, int n, unsigned long v) {
    char t[16]; int m = 0;
    if (!v) t[m++] = '0';
    while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d < 10 ? '0' + d : 'a' + d - 10); v >>= 4; }
    while (m) b[n++] = t[--m];
    return n;
}

/* The stack walker writes directly to a file descriptor in signal context. */
static int (*g_logw)(int, const char *, const char *);

static void dump_stack_fast(unsigned long rsp, int max) {
    for (int i = 0; i < max; i++) {
        unsigned long v = ((unsigned long *)rsp)[i];
        if (!v) continue;
        char c[192]; int k = 0;
        const char *pre = "  #";
        while (*pre) c[k++] = *pre++;
        { char t[24]; int m = 0; unsigned long x = (unsigned long)i;
          if (!x) t[m++] = '0';
          while (x) { unsigned d = (unsigned)(x & 0xf); t[m++] = (char)(d < 10 ? '0' + d : 'a' + d - 10); x >>= 4; }
          while (m) c[k++] = t[--m]; }
        c[k++] = ' '; c[k++] = '0'; c[k++] = 'x';
        { char t[24]; int m = 0; unsigned long x = v;
          if (!x) t[m++] = '0';
          while (x) { unsigned d = (unsigned)(x & 0xf); t[m++] = (char)(d < 10 ? '0' + d : 'a' + d - 10); x >>= 4; }
          while (m) c[k++] = t[--m]; }
        for (int j = 0; j < g_nlibs; j++) {
            unsigned long bb = (unsigned long)g_libs[j].base;
            if (v >= bb && v < bb + g_libs[j].mapsize) {
                c[k++] = ' '; c[k++] = '<'; c[k++] = ' '; 
                const char *nm = g_libs[j].name; int L = 0; while (nm[L]) L++;
                for (int q = 0; q < L && k < 150; q++) c[k++] = nm[q];
                c[k++] = '+'; c[k++] = '0'; c[k++] = 'x';
                { char t2[24]; int m2 = 0; unsigned long x2 = v - bb;
                  if (!x2) t2[m2++] = '0';
                  while (x2) { unsigned d = (unsigned)(x2 & 0xf); t2[m2++] = (char)(d < 10 ? '0' + d : 'a' + d - 10); x2 >>= 4; }
                  while (m2) c[k++] = t2[--m2]; }
                c[k++] = ' '; c[k++] = '>'; c[k++] = ' ';
                break;
            }
        }
        c[k++] = '\n'; c[k] = 0;
        syscall(SYS_write, 2, c, (unsigned long)k);
        if (g_logw) g_logw(6 /*ERROR*/, "d3d12ldr", c);
    }
}

/* Android services also receive the crash location through logcat. */
typedef int (*ldr_logw_t)(int, const char *, const char *);
static ldr_logw_t g_logw;
/* Look up addresses outside the loader's registry in the process mappings. */
static char g_maps_buf[16384];
static int maps_lookup(unsigned long addr, char *out, int outsz) {
    int fd = (int)syscall(SYS_openat, -100 /*AT_FDCWD*/, "/proc/self/maps", 0 /*O_RDONLY*/, 0);
    if (fd < 0) return 0;
    long tot = (long)syscall(SYS_read, fd, g_maps_buf, sizeof(g_maps_buf) - 1);
    syscall(SYS_close, fd);
    if (tot <= 0) return 0;
    g_maps_buf[tot] = 0;
    char *p = g_maps_buf;
    while (*p) {
        char *eol = p; while (*eol && *eol != '\n') eol++;
        unsigned long s = 0, e = 0; char *q = p;
        while (*q && *q != '-') { char c = *q;
            if (c >= '0' && c <= '9') s = s * 16 + (unsigned long)(c - '0');
            else if (c >= 'a' && c <= 'f') s = s * 16 + (unsigned long)(c - 'a' + 10);
            else if (c >= 'A' && c <= 'F') s = s * 16 + (unsigned long)(c - 'A' + 10);
            q++; }
        if (*q == '-') q++;
        while (*q && *q != ' ') { char c = *q;
            if (c >= '0' && c <= '9') e = e * 16 + (unsigned long)(c - '0');
            else if (c >= 'a' && c <= 'f') e = e * 16 + (unsigned long)(c - 'a' + 10);
            else if (c >= 'A' && c <= 'F') e = e * 16 + (unsigned long)(c - 'A' + 10);
            q++; }
        if (addr >= s && addr < e) {
            int sp = 0; char *r = p;
            while (*r && *r != '\n') { if (*r == ' ') sp++; if (sp == 5) break; r++; }
            int k = 0;
            if (sp == 5) { r++; while (*r && *r != '\n' && k < outsz - 1) out[k++] = *r++; }
            out[k] = 0;
            return 1;
        }
        p = eol; if (*p == '\n') p++;
    }
    return 0;
}
static int ap_str(char *b, int n, const char *s) { while (s && *s) b[n++] = *s++; return n; }
static int ap_hex(char *b, int n, unsigned long v) {
    char t[20]; int m = 0;
    if (!v) t[m++] = '0';
    while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d < 10 ? '0' + d : 'a' + d - 10); v >>= 4; }
    while (m) b[n++] = t[--m];
    return n;
}
static void ldr_logw_init(void) {
    if (g_logw) return;
    void *h = dlopen("liblog.so", RTLD_NOW);
    if (h) g_logw = (ldr_logw_t)dlsym(h, "__android_log_write");
}
static void segv(int sig, siginfo_t *si, void *uc) {
    { long tid = (long)syscall(SYS_gettid); char b[48]; int n = 0;
      b[n++] = '['; b[n++] = 'S'; b[n++] = 'E'; b[n++] = 'G'; b[n++] = 'V';
      b[n++] = ':'; b[n++] = 't'; b[n++] = '=';
      char tmp[16]; int m = 0; if (tid == 0) tmp[m++] = '0';
      while (tid > 0) { tmp[m++] = (char)('0' + tid % 10); tid /= 10; }
      while (m > 0) b[n++] = tmp[--m];
      b[n++] = ']'; b[n++] = '\n';
      syscall(SYS_write, 2, b, (unsigned long)n);
    }
    ucontext_t *u = uc;
    {
        unsigned long rip_ = (unsigned long)u->uc_mcontext.gregs[REG_RIP];
        unsigned long addr_ = (unsigned long)si->si_addr;
        char b[128]; int n = 0;
        b[n++]='['; b[n++]='S'; b[n++]='I'; b[n++]='G'; b[n++]=']'; b[n++]=' ';
        b[n++]='r'; b[n++]='i'; b[n++]='p'; b[n++]='=';
        { unsigned long v = rip_; char t[16]; int m = 0; if (!v) t[m++]='0';
          while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d<10?'0'+d:'a'+d-10); v >>= 4; }
          while (m) b[n++] = t[--m]; }
        b[n++]=' '; b[n++]='a'; b[n++]='d'; b[n++]='d'; b[n++]='r'; b[n++]='=';
        { unsigned long v = addr_; char t[16]; int m = 0; if (!v) t[m++]='0';
          while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d<10?'0'+d:'a'+d-10); v >>= 4; }
          while (m) b[n++] = t[--m]; }
        b[n++]=' '; b[n++]='r'; b[n++]='a'; b[n++]='x'; b[n++]='=';
        { unsigned long v = (unsigned long)u->uc_mcontext.gregs[REG_RAX]; char t[16]; int m = 0; if (!v) t[m++]='0';
          while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d<10?'0'+d:'a'+d-10); v >>= 4; }
          while (m) b[n++] = t[--m]; }
        b[n++]=' '; b[n++]='f'; b[n++]='s'; b[n++]='0'; b[n++]='=';
        { unsigned long v = 0; __asm__ __volatile__("movq %%fs:0, %0" : "=r"(v)); char t[16]; int m = 0; if (!v) t[m++]='0';
          while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d<10?'0'+d:'a'+d-10); v >>= 4; }
          while (m) b[n++] = t[--m]; }
        b[n++]='\n'; b[n]=0;
        syscall(SYS_write, 2, b, (unsigned long)n);
        if (g_logw) g_logw(6 /*ERROR*/, "d3d12ldr", b);
        {
            char lb[192]; int k = 0, hit = -1;
            k = ap_str(lb, k, "RIP ");
            for (int i = 0; i < g_nlibs; i++) {
                unsigned long bb = (unsigned long)g_libs[i].base;
                if (rip_ >= bb && rip_ < bb + g_libs[i].mapsize) { hit = i; break; }
            }
            if (hit >= 0) {
                k = ap_str(lb, k, g_libs[hit].name);
                k = ap_str(lb, k, "+0x");
                k = ap_hex(lb, k, rip_ - (unsigned long)g_libs[hit].base);
            } else {
                Dl_info di;
                if (dladdr((void *)rip_, &di) && di.dli_fname) {
                    k = ap_str(lb, k, di.dli_fname);
                    if (di.dli_sname) {
                        k = ap_str(lb, k, "!");
                        k = ap_str(lb, k, di.dli_sname);
                    }
                    k = ap_str(lb, k, "+0x");
                    k = ap_hex(lb, k, rip_ - (unsigned long)di.dli_fbase);
                } else {
                    char mp[96];
                    if (maps_lookup(rip_, mp, sizeof mp) && mp[0]) {
                        k = ap_str(lb, k, mp);
                    } else {
                        k = ap_str(lb, k, "NOT-OURS/anon");
                    }
                    k = ap_str(lb, k, " rip=0x");
                    k = ap_hex(lb, k, rip_);
                }
            }
            k = ap_str(lb, k, " phase=");
            k = ap_str(lb, k, g_phase_text ? g_phase_text : "?");
            lb[k] = 0;
            if (g_logw) g_logw(6, "d3d12ldr", lb);
        }
        for (int i = 0; i < g_nlibs; i++) {
            unsigned long bb = (unsigned long)g_libs[i].base;
            if (rip_ >= bb && rip_ < bb + g_libs[i].mapsize) {
                char c[160]; int k = 0;
                c[k++]=' '; c[k++]=' '; c[k++]='i'; c[k++]='n'; c[k++]=' ';
                const char *nm = g_libs[i].name; int L = 0; while (nm[L]) L++;
                for (int j = 0; j < L && k < 120; j++) c[k++] = nm[j];
                c[k++]=' '; c[k++]='+'; c[k++]='0'; c[k++]='x';
                { unsigned long v = rip_ - bb; char t[16]; int m = 0; if (!v) t[m++]='0';
                  while (v) { unsigned d = (unsigned)(v & 0xf); t[m++] = (char)(d<10?'0'+d:'a'+d-10); v >>= 4; }
                  while (m) c[k++] = t[--m]; }
                c[k++]='\n'; c[k]=0;
                syscall(SYS_write, 2, c, (unsigned long)k);
                if (g_logw) g_logw(6, "d3d12ldr", c);
            }
        }
        dump_stack_fast((unsigned long)u->uc_mcontext.gregs[REG_RSP], 40);
        _exit(128 + sig);
    }
    unsigned long rip = 0, rsp = 0, rbp = 0, rax = 0, rdi = 0, rsi = 0, rbx = 0;
#ifdef __x86_64__
    rip = (unsigned long)u->uc_mcontext.gregs[REG_RIP];
    rsp = (unsigned long)u->uc_mcontext.gregs[REG_RSP];
    rbp = (unsigned long)u->uc_mcontext.gregs[REG_RBP];
    rax = (unsigned long)u->uc_mcontext.gregs[REG_RAX];
    rdi = (unsigned long)u->uc_mcontext.gregs[REG_RDI];
    rsi = (unsigned long)u->uc_mcontext.gregs[REG_RSI];
    rbx = (unsigned long)u->uc_mcontext.gregs[REG_RBX];
#endif
    fprintf(stderr, "\n[SIG%s] addr=%p rip=%p rsp=%p rbp=%p phase=%d(%s)\n",
            sig == SIGABRT ? "ABRT" : sig == SIGSEGV ? "SEGV" : sig == SIGBUS ? "BUS" :
            sig == SIGILL ? "ILL" : sig == SIGFPE ? "FPE" : "?",
            si->si_addr, (void*)rip, (void*)rsp, (void*)rbp, g_phase, g_phase_text);
    fprintf(stderr, "  rax=%p rbx=%p rdi=%p rsi=%p\n", (void*)rax, (void*)rbx, (void*)rdi, (void*)rsi);
#ifdef __x86_64__
    fprintf(stderr, "  r8=%p r9=%p r10=%p r12=%p r13=%p r14=%p r15=%p\n",
            (void*)u->uc_mcontext.gregs[REG_R8], (void*)u->uc_mcontext.gregs[REG_R9],
            (void*)u->uc_mcontext.gregs[REG_R10], (void*)u->uc_mcontext.gregs[REG_R12],
            (void*)u->uc_mcontext.gregs[REG_R13], (void*)u->uc_mcontext.gregs[REG_R14],
            (void*)u->uc_mcontext.gregs[REG_R15]);
#endif
    for (int i = 0; i < g_nlibs; i++) {
        unsigned long b = (unsigned long)g_libs[i].base;
        if (rip >= b && rip < b + g_libs[i].mapsize)
            fprintf(stderr, "  fault inside %s +0x%lx\n", g_libs[i].name, rip - b);
    }
    /* bytes at rip */
    if (rip) {
        if (mem_readable(rip)) {
            fprintf(stderr, "  bytes at rip:");
            for (int i = 0; i < 12; i++) fprintf(stderr, " %02x", ((unsigned char*)rip)[i]);
            fprintf(stderr, "\n");
        } else {
            fprintf(stderr, "  rip not readable (jumped to unmapped/garbage)\n");
        }
    }
    /* crude rbp chain */
    if (rax && mem_readable(rax)) {
        unsigned long *v = (unsigned long *)rax;
        fprintf(stderr, "  vtable/obj @ %p:", (void*)rax);
        for (int i = 0; i < 4; i++) fprintf(stderr, " %p", (void*)v[i]);
        fprintf(stderr, "\n");
        if (mem_readable(rax + 0xe8))
            fprintf(stderr, "  *(obj+0xe8) = %p\n", (void*)*(unsigned long *)(rax + 0xe8));
        if (mem_readable(rax + 0x10))
            fprintf(stderr, "  *(obj+0x10) = %p\n", (void*)*(unsigned long *)(rax + 0x10));
    }
    dump_stack(rsp, 25);
    unsigned long *fp = (unsigned long*)rbp;
    for (int i = 0; i < 8 && fp && mem_readable((unsigned long)fp); i++) {
        unsigned long ret = fp[1];
        const char *where = "?";
        long off = 0;
        for (int k = 0; k < g_nlibs; k++) {
            unsigned long b = (unsigned long)g_libs[k].base;
            if (ret >= b && ret < b + g_libs[k].mapsize) { where = g_libs[k].name; off = (long)(ret - b); }
        }
        fprintf(stderr, "  frame[%d] ret=%p (%s+0x%lx)\n", i, (void*)ret, where, (unsigned long)off);
        fp = (unsigned long*)fp[0];
    }
    _exit(139);
}

#define REL(l, off) ((void *)((char *)(l)->base + ((off) - (l)->minv)))

static int env_on(const char *n) { const char *v = getenv(n); return v && *v && *v != '0'; }

static void *find_symbol_in(lib_t *l, const char *name) {
    for (size_t i = 0; i < l->nsyms; i++)
        if (l->syms[i].st_name && l->syms[i].st_name < l->strsz &&
            l->syms[i].st_shndx != SHN_UNDEF &&
            !strcmp(l->strs + l->syms[i].st_name, name))
            return (void*)((char*)l->base + (l->syms[i].st_value - l->minv));
    return NULL;
}

/* Each thread initializes its guest TLS blocks from the corresponding module's PT_TLS
 * image. */
static inline void *fs_base_ptr(void) { return __builtin_thread_pointer(); }

#define TLS_MAX_MODS MAXLIBS
#include "tls-state.h"

/* Resolver diagnostics use write directly: stdio and allocation can themselves require
 * TLS. */
static void dbg_s(const char *s) { unsigned n = 0; while (s[n]) n++; if (n) syscall(__NR_write, 2, s, n); }
static void dbg_hex(unsigned long v) {
    char b[20]; int i = 19; b[19] = 0;
    if (!v) { dbg_s("0"); return; }
    while (v && i > 0) { int d = (int)(v & 15); b[--i] = (char)(d < 10 ? '0' + d : 'a' + d - 10); v >>= 4; }
    dbg_s(b + i);
}
static void dbg_ptr(const void *p) { dbg_s("0x"); dbg_hex((unsigned long)p); }
static void dbg_dec(long v) {
    char b[24]; int i = 23; b[23] = 0;
    int neg = (v < 0); unsigned long u = neg ? (unsigned long)(-v) : (unsigned long)v;
    if (!u) { dbg_s("0"); return; }
    while (u && i > 0) { b[--i] = (char)('0' + (u % 10)); u /= 10; }
    if (neg) b[--i] = '-';
    dbg_s(b + i);
}

static void *lib_tls_block(lib_t *l) {
    /* Shared TLS mode uses one image per module and assumes a single guest thread. */
    static void *g_shared[MAXLIBS];
    static int shared_mode = -1;
    if (shared_mode < 0) { const char *e = getenv("TLS_SHARED"); shared_mode = (e && *e && *e != '0'); }
    if (shared_mode) {
        int i2 = (int)(l - g_libs);
        if (i2 < 0 || i2 >= MAXLIBS) return NULL;
        if (!g_shared[i2]) {
            size_t sz = l->tls_size ? ((l->tls_size + 0xfff) & ~(size_t)0xfff) : 0x1000;
            void *b = calloc(1, sz);
            { const char *ni = getenv("TLS_NOINIT"); if (!(ni && *ni && *ni != '0')) {
                  if (l->tls_init && l->tls_init_size) memcpy(b, l->tls_init, l->tls_init_size); } }
            g_shared[i2] = b;
        }
        return g_shared[i2];
    }
    struct tls_state *st = cur_tls_state();
    int idx = (int)(l - g_libs);
    if (!st || idx < 0 || idx >= TLS_MAX_MODS) {
        static int once2;
        if (!once2) { once2 = 1; dbg_s("[tls] lib_tls_block fail st="); dbg_ptr(st);
            dbg_s(" idx="); dbg_dec(idx); dbg_s("\n"); }
        return NULL;
    }
    if (!st->blocks[idx]) {
        size_t sz = l->tls_size ? ((l->tls_size + 0xfff) & ~(size_t)0xfff) : 0x1000;
        void *b = calloc(1, sz);
        if (!b) return NULL;
        { const char *ni = getenv("TLS_NOINIT"); if (!(ni && *ni && *ni != '0')) {
              if (l->tls_init && l->tls_init_size) memcpy(b, l->tls_init, l->tls_init_size); } }
        st->blocks[idx] = b;
    }
    return st->blocks[idx];
}

static void *tls_block_by_mod(int mod) {
    if (mod <= 0 || mod > MAXLIBS) return NULL;
    lib_t *l = &g_libs[mod - 1];
    if (!l->base) {
        static int once;
        if (!once) { once = 1; fprintf(stderr, "[tls] mod=%d has no base (g_nlibs=%d)\n", mod, g_nlibs); }
        return NULL;
    }
    return lib_tls_block(l);
}

static void r69_tls_sink_note(int mod, size_t off, size_t sz) {
    static int n;
    if (n >= 40) return;
    n++;
    if (!g_logw) return;
    char lb[192]; int k = 0;
    k = ap_str(lb, k, "TLS SINK mod="); k = ap_hex(lb, k, (unsigned long)mod);
    k = ap_str(lb, k, " off=0x"); k = ap_hex(lb, k, (unsigned long)off);
    k = ap_str(lb, k, " size=0x"); k = ap_hex(lb, k, (unsigned long)sz);
    k = ap_str(lb, k, " tid="); k = ap_hex(lb, k, (unsigned long)syscall(SYS_gettid));
    lb[k] = 0;
    g_logw(3, "d3d12ldr", lb);
}

/* Each descriptor encodes the defining module and byte offset; resolution selects the
 * calling thread's block. */
__attribute__((noinline, used)) static void *tlsdesc_helper(uint64_t arg) {
    int mod = (int)(arg >> 32);
    uint32_t off = (uint32_t)arg;
    void *blk = tls_block_by_mod(mod);
    if (!blk) blk = g_tls_sink;
    return (void *)((char *)blk + off - (char *)fs_base_ptr());
}

/* The x86-64 TLSDESC ABI passes the descriptor in RAX and returns a
 * thread-pointer-relative offset. Preserve the caller's live integer and vector registers
 * across the C helper. */
__attribute__((naked, used)) static void *shim_tlsdesc_resolver(void) {
    __asm__ __volatile__(
        "push %rdi\n\tpush %rsi\n\tpush %rdx\n\tpush %rcx\n\t"
        "push %r8\n\tpush %r9\n\tpush %r10\n\tpush %r11\n\t"
        "sub $264, %rsp\n\t"
        "movups %xmm0, 0(%rsp)\n\tmovups %xmm1, 16(%rsp)\n\tmovups %xmm2, 32(%rsp)\n\tmovups %xmm3, 48(%rsp)\n\t"
        "movups %xmm4, 64(%rsp)\n\tmovups %xmm5, 80(%rsp)\n\tmovups %xmm6, 96(%rsp)\n\tmovups %xmm7, 112(%rsp)\n\t"
        "movups %xmm8, 128(%rsp)\n\tmovups %xmm9, 144(%rsp)\n\tmovups %xmm10, 160(%rsp)\n\tmovups %xmm11, 176(%rsp)\n\t"
        "movups %xmm12, 192(%rsp)\n\tmovups %xmm13, 208(%rsp)\n\tmovups %xmm14, 224(%rsp)\n\tmovups %xmm15, 240(%rsp)\n\t"
        "movq 8(%rax), %rdi\n\t"
        "call tlsdesc_helper\n\t"
        "movups 0(%rsp), %xmm0\n\tmovups 16(%rsp), %xmm1\n\tmovups 32(%rsp), %xmm2\n\tmovups 48(%rsp), %xmm3\n\t"
        "movups 64(%rsp), %xmm4\n\tmovups 80(%rsp), %xmm5\n\tmovups 96(%rsp), %xmm6\n\tmovups 112(%rsp), %xmm7\n\t"
        "movups 128(%rsp), %xmm8\n\tmovups 144(%rsp), %xmm9\n\tmovups 160(%rsp), %xmm10\n\tmovups 176(%rsp), %xmm11\n\t"
        "movups 192(%rsp), %xmm12\n\tmovups 208(%rsp), %xmm13\n\tmovups 224(%rsp), %xmm14\n\tmovups 240(%rsp), %xmm15\n\t"
        "add $264, %rsp\n\t"
        "pop %r11\n\tpop %r10\n\tpop %r9\n\tpop %r8\n\t"
        "pop %rcx\n\tpop %rdx\n\tpop %rsi\n\tpop %rdi\n\t"
        "ret\n\t");
}

static lib_t *tls_sym_lookup(lib_t *l, Elf64_Sym *tsym, uint64_t *tv) {
    *tv = 0;
    if (tsym && tsym->st_shndx != SHN_UNDEF) { *tv = tsym->st_value; return l; }
    if (!tsym || !tsym->st_name || tsym->st_name >= l->strsz) return l;
    const char *nm = l->strs + tsym->st_name;
    for (int k = 0; k < g_nlibs; k++) {
        if (&g_libs[k] == l) continue;
        for (size_t j = 0; j < g_libs[k].nsyms; j++) {
            if (g_libs[k].syms[j].st_shndx == SHN_UNDEF) continue;
            if (g_libs[k].syms[j].st_name && g_libs[k].syms[j].st_name < g_libs[k].strsz &&
                !strcmp(g_libs[k].strs + g_libs[k].syms[j].st_name, nm)) {
                *tv = g_libs[k].syms[j].st_value;
                return &g_libs[k];
            }
        }
    }
    return l;
}

/* Same ELF spelling, different ABI. _GNU_SOURCE selects the GNU spelling
 * in the NDK headers; explicitly name the POSIX bionic export as well. */
static void *strerror_abi(const lib_t *l, size_t i) {
    if (l && l->glibc_base_ver && l->versions && i < l->nsyms &&
        (l->versions[i] & 0x7fff) == l->glibc_base_ver) return (void*)strerror_r;
    return (void*)host_posix_strerror;
}
static const void *guest_vrange(lib_t *l,uint64_t va,size_t n) {
    if(va<l->minv || va-l->minv>l->mapsize || n>l->mapsize-(va-l->minv))return NULL;
    return REL(l,va);
}
static int guest_str_eq(const lib_t*l,size_t off,const char *str) {
    size_t n=strlen(str)+1;return off<=l->strsz && n<=l->strsz-off && !memcmp(l->strs+off,str,n);
}
static void guest_import_versions(lib_t *l,uint64_t vs,uint64_t vn,unsigned count) {
    if(vs && l->nsyms<=SIZE_MAX/sizeof(*l->versions))
        l->versions=guest_vrange(l,vs,l->nsyms*sizeof(*l->versions));
    while(vn && count--){
        const Elf64_Verneed *v=guest_vrange(l,vn,sizeof(*v)); if(!v)break;
        if(guest_str_eq(l,v->vn_file,"libc.so.6")){
            l->needs_glibc=1;
            uint64_t at=vn+v->vn_aux;
            for(unsigned j=0;j<v->vn_cnt;j++){
                const Elf64_Vernaux *a=guest_vrange(l,at,sizeof(*a));if(!a)break;
                if(guest_str_eq(l,a->vna_name,"GLIBC_2.2.5"))l->glibc_base_ver=a->vna_other&0x7fff;
                if(!a->vna_next)break;
                at+=a->vna_next;
            }
        }
        if(!v->vn_next)break;
        vn+=v->vn_next;
    }
}
static void apply_lib(lib_t *l, Elf64_Rela *rela, size_t n, const char *seg) {
    const char *ws = getenv("WEAK_STUB"); if (ws && !*ws) ws = NULL;
    for (size_t i = 0; i < n; i++) {
        uint32_t type = ELF64_R_TYPE(rela[i].r_info);
        uint32_t symi = ELF64_R_SYM(rela[i].r_info);
        uint64_t *loc = (uint64_t*)((char*)l->base + (rela[i].r_offset - l->minv));
        if (type == R_X86_64_RELATIVE) {
            *loc = (uint64_t)((char*)l->base + (rela[i].r_addend - l->minv));
            continue;
        }
        /* TLS relocations use the defining module's ID, including when a different library
         * references the symbol. */
        if (type == R_X86_64_DTPMOD64 || type == R_X86_64_DTPOFF64) {
            Elf64_Sym *tsym = (symi < l->nsyms) ? &l->syms[symi] : NULL;
            const char *tnm = (tsym && tsym->st_name < l->strsz) ? l->strs + tsym->st_name : NULL;
            int mod = (int)(l - g_libs) + 1;
            uint64_t off = 0;
            if (tsym && tsym->st_shndx != SHN_UNDEF) {
                off = tsym->st_value;
            } else if (tnm) {
                for (int k = 0; k < g_nlibs; k++) {
                    if (&g_libs[k] == l) continue;
                    for (size_t j = 0; j < g_libs[k].nsyms; j++) {
                        if (g_libs[k].syms[j].st_shndx == SHN_UNDEF) continue;
                        if (g_libs[k].syms[j].st_name && g_libs[k].syms[j].st_name < g_libs[k].strsz &&
                            !strcmp(g_libs[k].strs + g_libs[k].syms[j].st_name, tnm)) {
                            mod = k + 1;
                            off = g_libs[k].syms[j].st_value;
                            goto tls_done;
                        }
                    }
                }
            }
        tls_done:
            *loc = (type == R_X86_64_DTPMOD64) ? (uint64_t)mod : (off + rela[i].r_addend);
            continue;
        }
        if (type == R_X86_64_TPOFF64) {
            Elf64_Sym *tsym = (symi < l->nsyms) ? &l->syms[symi] : NULL;
            uint64_t tv = 0;
            lib_t *def = tls_sym_lookup(l, tsym, &tv);
            void *blk = lib_tls_block(def);
            long tpoff = (long)((char *)blk - (char *)fs_base_ptr());
            *loc = (uint64_t)(tpoff + (long)tv + (long)rela[i].r_addend);
            printf("  [tls] %s TPOFF64 %s off=0x%lx tpoff=%ld (initial-exec: 仅加载线程有效)\n",
                   strrchr(l->name, '/') ? strrchr(l->name, '/') + 1 : l->name,
                   (tsym && tsym->st_name < l->strsz) ? l->strs + tsym->st_name : "?",
                   (unsigned long)tv, tpoff);
            continue;
        }
        if (type == 36 /* R_X86_64_TLSDESC */) {
            Elf64_Sym *tsym = (symi < l->nsyms) ? &l->syms[symi] : NULL;
            uint64_t tv = 0;
            lib_t *def = tls_sym_lookup(l, tsym, &tv);
            int mod = (int)(def - g_libs) + 1;
            uint32_t off = (uint32_t)(tv + (uint64_t)rela[i].r_addend);
            uint64_t *d = loc;
            d[0] = (uint64_t)(uintptr_t)&shim_tlsdesc_resolver;
            d[1] = ((uint64_t)(uint32_t)mod << 32) | (uint64_t)off;
            printf("  [tls] %s TLSDESC %s mod=%d off=0x%x (dynamic)\n",
                   strrchr(l->name, '/') ? strrchr(l->name, '/') + 1 : l->name,
                   (tsym && tsym->st_name < l->strsz) ? l->strs + tsym->st_name : "?", mod, off);
            continue;
        }
        if (type != R_X86_64_GLOB_DAT && type != R_X86_64_JUMP_SLOT && type != R_X86_64_64)
            continue;
        Elf64_Sym *sym = (symi < l->nsyms) ? &l->syms[symi] : NULL;
        const char *nm = (sym && sym->st_name < l->strsz) ? l->strs + sym->st_name : NULL;
        uint64_t val = 0;
        if (sym && sym->st_shndx != SHN_UNDEF) {
            val = (uint64_t)((char*)l->base + (sym->st_value - l->minv));
        } else {
            void *sa = nm && !strcmp(nm,"strerror_r") ? strerror_abi(l,symi) : shim_lookup(nm);
            if (!sa && nm) {
                for (int k = 0; k < g_nlibs; k++) {
                    if (&g_libs[k] == l) continue;
                    void *r = find_symbol_in(&g_libs[k], nm);
                    if (r && (unsigned long)r >= (unsigned long)g_libs[k].base &&
                        (unsigned long)r < (unsigned long)g_libs[k].base + g_libs[k].mapsize) {
                        sa = r; break;
                    }
                }
            }
            if (!sa) { sa = (nm && nm[0]) ? dlsym(RTLD_DEFAULT, nm) : NULL; }
            if (sa) {
                val = (uint64_t)sa;
            } else if (sym && ELF64_ST_BIND(sym->st_info) == STB_WEAK) {
                /* Unresolved weak functions can use a diagnostic stub when the relocation
                 * names a function. */
                if (ELF64_ST_TYPE(sym->st_info) == STT_FUNC && ws) {
                    extern long shim_weak_stub(void);
                    val = (uint64_t)(uintptr_t)&shim_weak_stub;
                } else {
                    val = 0;
                }
            } else {
                fprintf(stderr, "  UNRESOLVED[%s/%s]: %s\n", l->name, seg, nm ? nm : "(null)");
                continue;
            }
        }
        *loc = val + (type == R_X86_64_64 ? rela[i].r_addend : 0);
    }
}

static void *load_so(const char *path);
/* All relocation destinations in the qualified builds are writable. Match
 * the exact load layout as well as the build ID: the mapping loop below
 * assumes that each non-writable segment starts on a separate 4 KiB page. */
static int share_elf_pages(const char *path, const void *map, size_t size,
                           const Elf64_Ehdr *eh, const Elf64_Phdr *ph) {
    static const struct shared_elf {
        const char *name;
        size_t size, note_offset;
        unsigned phnum;
        unsigned char id[20];
        struct { uint64_t off, va, file, mem; unsigned flags; } seg[4];
    } builds[] = {
        {"amdxc64.so", 177214696, 0x300, 12,
         {0xb4,0x85,0x98,0x58,0x9f,0x6d,0x59,0x45,0xe7,0x98,
          0x55,0xe3,0x24,0x79,0x18,0xb8,0x78,0x4c,0x3d,0x26},
         {{0,0,0x9026b0,0x9026b0,PF_R},
          {0x903000,0x903000,0x4b40e9d,0x4b40e9d,PF_R|PF_X},
          {0x5444000,0x5444000,0x49bcc71,0x49bcc71,PF_R},
          {0x9e00cf0,0x9e01cf0,0xaffe70,0xbf8b70,PF_R|PF_W}}},
        {"libcrypto.so.3", 6386528, 0x2e0, 12,
         {0x0e,0xbc,0xfe,0xae,0xe2,0x73,0xdc,0x86,0x0b,0x29,0xe0,0x67,0xd2,0x55,0xde,0xf7,0x04,0x18,0x5b,0x41},
         {{0x0,0x0,0xe3a00,0xe3a00,PF_R},
          {0xe4000,0xe4000,0x393f11,0x393f11,PF_R|PF_X},
          {0x478000,0x478000,0x11ec64,0x11ec64,PF_R},
          {0x5977b0,0x5977b0,0x7f2d8,0x82508,PF_R|PF_W}}},
        {"libstdc++.so.6", 2735712, 0x318, 13,
         {0x3a,0x7a,0x8c,0x6b,0xd9,0x22,0xe6,0x31,0x4e,0xdb,0x7a,0x71,0x0f,0xdc,0x02,0x93,0x26,0x5c,0x2c,0x42},
         {{0x0,0x0,0xa2968,0xa2968,PF_R},
          {0xa3000,0xa3000,0x15a371,0x15a371,PF_R|PF_X},
          {0x1fe000,0x1fe000,0x8be80,0x8be80,PF_R},
          {0x28a9f0,0x28a9f0,0x10930,0x14a50,PF_R|PF_W}}},
        {"libgallium-26.0.8.so", 23538240, 0x2e0, 12,
         {0xdb,0xc9,0xf8,0x60,0x47,0xc8,0x9e,0xee,0x0a,0x47,0xad,0xef,0xc0,0xd3,0x86,0x5d,0x50,0x85,0x3e,0xe1},
         {{0x0,0x0,0x7be40,0x7be40,PF_R},
          {0x7c000,0x7c000,0xa68bf1,0xa68bf1,PF_R|PF_X},
          {0xae5000,0xae5000,0x9c50c0,0x9c50c0,PF_R},
          {0x14aab88,0x14abb88,0x7b978,0xacc18,PF_R|PF_W}}},
        {"libgallium-26.0.8.so", 23538288, 0x2e0, 12,
         {0x4f,0xcd,0x7f,0x7a,0xfe,0xd4,0x8f,0x21,0xb8,0x2d,0x32,0xb6,0xf1,0x77,0xb6,0x5b,0x91,0xa2,0x68,0xdb},
         {{0x0,0x0,0x7be78,0x7be78,PF_R},
          {0x7c000,0x7c000,0xa68cf1,0xa68cf1,PF_R|PF_X},
          {0xae5000,0xae5000,0x9c5100,0x9c5100,PF_R},
          {0x14aab88,0x14abb88,0x7b978,0xacc18,PF_R|PF_W}}},
        {"libgallium-26.0.8.so", 23542848, 0x2e0, 12,
         {0xb4,0xaf,0xa4,0x72,0x70,0xce,0xe4,0x53,0xbf,0x34,0xad,0x89,0xd7,0x12,0x0a,0xe7,0xb9,0x46,0x12,0x0b},
         {{0x0,0x0,0x7bf50,0x7bf50,PF_R},
          {0x7c000,0x7c000,0xa696b1,0xa696b1,PF_R|PF_X},
          {0xae6000,0xae6000,0x9c52a8,0x9c52a8,PF_R},
          {0x14abb68,0x14acb68,0x7b9d8,0xacc78,PF_R|PF_W}}},
        {"libgallium-26.0.8.so", 23543040, 0x2e0, 12,
         {0x68,0x1f,0x46,0xd5,0x59,0xed,0x6c,0x3b,0xe6,0x8c,0xb7,0xb0,0x8d,0xe6,0xa5,0x9b,0x24,0xf6,0xb4,0x1b},
         {{0x0,0x0,0x7bf50,0x7bf50,PF_R},
          {0x7c000,0x7c000,0xa69bf1,0xa69bf1,PF_R|PF_X},
          {0xae6000,0xae6000,0x9c5318,0x9c5318,PF_R},
          {0x14abb68,0x14acb68,0x7b9d8,0xacc78,PF_R|PF_W}}},
        {"libgallium-26.0.8.so", 23547192, 0x2e0, 12,
         {0xf8,0x93,0x68,0xbd,0x52,0x11,0xa2,0x06,0x0f,0x36,0xc9,0xf9,0xb7,0x55,0xfd,0xfb,0xb9,0x45,0xaf,0x4a},
         {{0x0,0x0,0x7bf50,0x7bf50,PF_R},
          {0x7c000,0x7c000,0xa6a031,0xa6a031,PF_R|PF_X},
          {0xae7000,0xae7000,0x9c5338,0x9c5338,PF_R},
          {0x14acb68,0x14adb68,0x7b9d8,0xacc78,PF_R|PF_W}}},
        {"libgallium-26.0.8.so", 22455544, 0x2e0, 12,
         {0xc7,0x22,0x46,0x30,0x09,0x32,0x49,0xc7,0x21,0x31,
          0x25,0xe5,0x90,0xde,0x87,0x43,0xd2,0x23,0x1d,0x18},
         {{0,0,0x7baf8,0x7baf8,PF_R},
          {0x7c000,0x7c000,0xa67871,0xa67871,PF_R|PF_X},
          {0xae4000,0xae4000,0x8bed28,0x8bed28,PF_R},
          {0x13a2d48,0x13a3d48,0x7b7b8,0xaca58,PF_R|PF_W}}}
    };
    const struct shared_elf *build = NULL;
    for (size_t i=0; i<sizeof(builds)/sizeof(builds[0]); i++)
        if (size == builds[i].size && !strcmp(libshort(path), builds[i].name)) {
            build = &builds[i]; break;
        }
    if (!build || eh->e_machine != EM_X86_64 || eh->e_phoff != sizeof(*eh) ||
        eh->e_phentsize != sizeof(*ph) || eh->e_phnum != build->phnum ||
        sysconf(_SC_PAGESIZE) != 4096) return 0;
    static const unsigned char header[] = {4,0,0,0,20,0,0,0,NT_GNU_BUILD_ID,0,0,0,'G','N','U',0};
    unsigned n=0; int found_id=0;
    for (int i=0; i<eh->e_phnum; i++) {
        if (ph[i].p_type == PT_NOTE && ph[i].p_offset == build->note_offset &&
            ph[i].p_filesz == sizeof(header)+sizeof(build->id)) {
            const char *note = (const char *)map + build->note_offset;
            found_id = !memcmp(note, header, sizeof(header)) &&
                       !memcmp(note+sizeof(header), build->id, sizeof(build->id));
        }
        if (ph[i].p_type != PT_LOAD) continue;
        if (n >= 4 || ph[i].p_offset != build->seg[n].off ||
            ph[i].p_vaddr != build->seg[n].va || ph[i].p_filesz != build->seg[n].file ||
            ph[i].p_memsz != build->seg[n].mem || ph[i].p_flags != build->seg[n].flags) return 0;
        n++;
    }
    return found_id && n == 4;
}

static lib_t *load_elf_locked(const char *path) {
    /* Callers reuse an existing handle before requesting another slot. */
    if (g_nlibs >= MAXLIBS) { errno = ENOSPC; return NULL; }
    int fd = open(path, O_RDONLY);
    if (fd < 0) { perror(path); return NULL; }
    struct stat st;
    if (fstat(fd, &st) < 0 || st.st_size < (off_t)sizeof(Elf64_Ehdr)) { close(fd); return NULL; }
    void *map = mmap(NULL, st.st_size, PROT_READ, MAP_PRIVATE, fd, 0);
    if (map == MAP_FAILED) { perror("mmap"); close(fd); return NULL; }
    Elf64_Ehdr *eh = map;
    Elf64_Phdr *ph = (Elf64_Phdr*)((char*)map + eh->e_phoff);
    uint64_t minv = ~0ull, maxv = 0;
    for (int i = 0; i < eh->e_phnum; i++) {
        if (ph[i].p_type != PT_LOAD) continue;
        if (ph[i].p_vaddr < minv) minv = ph[i].p_vaddr;
        if (ph[i].p_vaddr + ph[i].p_memsz > maxv) maxv = ph[i].p_vaddr + ph[i].p_memsz;
    }
    size_t mapsize = ((maxv - minv) + 0xfff) & ~(size_t)0xfff;
    void *base = mmap(NULL, mapsize, PROT_READ|PROT_WRITE|PROT_EXEC,
                      MAP_PRIVATE|MAP_ANONYMOUS, -1, 0);
    if (base == MAP_FAILED) { perror("mmap anon"); munmap(map, st.st_size); close(fd); return NULL; }
    int share = share_elf_pages(path, map, st.st_size, eh, ph);
    if (share) {
        for (int i=0; i<eh->e_phnum; i++) {
            if (ph[i].p_type != PT_LOAD || (ph[i].p_flags & PF_W)) continue;
            size_t len = ph[i].p_filesz & ~(size_t)4095;
            void *at = (char *)base + (ph[i].p_vaddr-minv);
            int prot = PROT_READ | ((ph[i].p_flags & PF_X) ? PROT_EXEC : 0);
            /* MAP_FIXED replaces only whole pages inside our new reservation. */
            if (mmap(at, len, prot, MAP_PRIVATE|MAP_FIXED, fd, ph[i].p_offset) == MAP_FAILED) {
                /* Restart the entire unpublished mapping with anonymous backing. */
                munmap(base, mapsize);
                base = mmap(NULL, mapsize, PROT_READ|PROT_WRITE|PROT_EXEC,
                            MAP_PRIVATE|MAP_ANONYMOUS, -1, 0);
                if (base == MAP_FAILED) { munmap(map, st.st_size); close(fd); return NULL; }
                share = 0;
                break;
            }
        }
    }
    for (int i = 0; i < eh->e_phnum; i++) {
        if (ph[i].p_type != PT_LOAD) continue;
        size_t skip = share && !(ph[i].p_flags & PF_W) ? ph[i].p_filesz & ~(size_t)4095 : 0;
        size_t tail = ph[i].p_filesz - skip;
        if (tail) memcpy((char*)base + (ph[i].p_vaddr-minv) + skip,
                         (char*)map + ph[i].p_offset + skip, tail);
    }
    Elf64_Dyn *dyn = NULL;
    void *eh_hdr = NULL;
    size_t tls_size = 0;
    const void *tls_init = NULL;
    size_t tls_init_size = 0;
    for (int i = 0; i < eh->e_phnum; i++) {
        if (ph[i].p_type == PT_DYNAMIC) dyn = (Elf64_Dyn*)((char*)map + ph[i].p_offset);
        if (ph[i].p_type == 0x6474e550)  /* PT_GNU_EH_FRAME */
            eh_hdr = (char*)base + (ph[i].p_vaddr - minv);
        if (ph[i].p_type == PT_TLS) {
            tls_size = ph[i].p_memsz;
            tls_init = (char*)base + (ph[i].p_vaddr - minv);
            tls_init_size = ph[i].p_filesz;
        }
    }

    lib_t *l = &g_libs[g_nlibs];
    memset(l, 0, sizeof(*l));
    snprintf(l->name, sizeof(l->name), "%s", path);
    l->base = base; l->minv = minv; l->mapsize = mapsize; l->eh_hdr = eh_hdr;
    l->tls_size = tls_size;
    l->tls_init = tls_init; l->tls_init_size = tls_init_size;
    /* Preserve the program headers so unwinders can locate PT_GNU_EH_FRAME at runtime. */
    l->phnum = eh->e_phnum;
    l->phdrs = (Elf64_Phdr *)malloc(sizeof(Elf64_Phdr) * (size_t)eh->e_phnum);
    if (l->phdrs) memcpy(l->phdrs, ph, sizeof(Elf64_Phdr) * (size_t)eh->e_phnum);

    uint64_t vs=0,vn=0; unsigned vn_count=0;
    uint64_t relasz=0, relaoff=0, jmprel=0, pltrelsz=0, symtab=0, strtab=0, strsz=0;
    for (Elf64_Dyn *d = dyn; d && d->d_tag != DT_NULL; d++) {
        switch (d->d_tag) {
            case DT_RELA: relaoff = d->d_un.d_ptr; break;
            case DT_RELASZ: relasz = d->d_un.d_val; break;
            case DT_JMPREL: jmprel = d->d_un.d_ptr; break;
            case DT_PLTRELSZ: pltrelsz = d->d_un.d_val; break;
            case DT_VERSYM: vs=d->d_un.d_ptr;break;
            case DT_VERNEED: vn=d->d_un.d_ptr;break;
            case DT_VERNEEDNUM: vn_count=d->d_un.d_val;break;
            case DT_SYMTAB: symtab = d->d_un.d_ptr; break;
            case DT_STRTAB: strtab = d->d_un.d_ptr; break;
            case DT_STRSZ: strsz = d->d_un.d_val; break;
            case DT_INIT: l->init_fn = d->d_un.d_ptr; break;
            case DT_INIT_ARRAY: l->init_arr = d->d_un.d_ptr; break;
            case DT_INIT_ARRAYSZ: l->init_arrsz = d->d_un.d_val; break;
            default: break;
        }
    }
    l->syms = REL(l, symtab);
    l->strs = REL(l, strtab);
    l->strsz = strsz;
    /* Size the symbol table from .dynsym; the string table can occupy a nonadjacent
     * section. */
    l->nsyms = 0;
    if (eh->e_shoff && eh->e_shentsize) {
        Elf64_Shdr *sh = (Elf64_Shdr *)((char *)map + eh->e_shoff);
        for (int i = 0; i < eh->e_shnum; i++) {
            if (sh[i].sh_type == SHT_DYNSYM && sh[i].sh_entsize) {
                l->nsyms = sh[i].sh_size / sh[i].sh_entsize;
                break;
            }
        }
    }
    if (!l->nsyms && strtab > symtab) l->nsyms = (strtab - symtab) / sizeof(Elf64_Sym);
    guest_import_versions(l,vs,vn,vn_count);
    l->link.bias=(uintptr_t)base-minv; l->link.name=l->name;
    for(int k=0;k<eh->e_phnum;k++)if(ph[k].p_type==PT_DYNAMIC)
        l->link.dyn=(Elf64_Dyn*)(l->link.bias+ph[k].p_vaddr);
    if(g_nlibs){l->link.prev=&g_libs[g_nlibs-1].link;l->link.prev->next=&l->link;}
    atomic_fetch_add_explicit(&g_nlibs,1,memory_order_release);
    /* Map the declared dependencies before resolving symbols across libraries. */
    for (Elf64_Dyn *d = dyn; d && d->d_tag != DT_NULL; d++) {
        if (d->d_tag != DT_NEEDED) continue;
        const char *dep = l->strs + d->d_un.d_val;
        int have = 0;
        for (int k = 0; k < g_nlibs; k++) {
            const char *b = strrchr(g_libs[k].name, '/');
            if (b && !strcmp(b + 1, dep)) { have = 1; break; }
        }
        if (have) continue;
        char dp[512];
        int got = 0;
        const char *md = mesa_dir();
        if (md) {
            snprintf(dp, sizeof dp, "%s/%s", md, dep);
            if (access(dp, R_OK) == 0) { load_so(dp); got = 1; }
        }
        if (!got) {
            snprintf(dp, sizeof dp, ACC_GUEST_RUNTIME "/wsl_drivers/%s", dep);
            if (access(dp, R_OK) == 0) { load_so(dp); }
        }
    }
    if (relasz) apply_lib(l, REL(l, relaoff), relasz / sizeof(Elf64_Rela), ".rela.dyn");
    if (pltrelsz) apply_lib(l, REL(l, jmprel), pltrelsz / sizeof(Elf64_Rela), ".rela.plt");
    /* dyn and section headers were the last users of the input view.
     * Runtime pointers refer to base (or the copied phdrs), not to map. */
    munmap(map, st.st_size);
    close(fd);
    return l;
}
static lib_t *load_elf(const char *path) {
    pthread_mutex_lock(&guest_load_lock);
    lib_t *l=load_elf_locked(path);
    pthread_mutex_unlock(&guest_load_lock);
    return l;
}


/* Register the mapped exception-handling frames with the guest unwinder. */
static void register_unwind(lib_t *l) {
    if (!l->eh_hdr) return;
    static char store[MAXLIBS][256];
    unsigned char *hdr = (unsigned char *)l->eh_hdr;
    if (hdr[0] != 1) { printf("  [unwind] %s unknown eh_frame_hdr version %d\n", l->name, hdr[0]); return; }
    if (hdr[1] != 0x1b) { printf("  [unwind] %s enc=0x%02x unsupported\n", l->name, hdr[1]); return; }
    int32_t off;
    memcpy(&off, hdr + 4, 4);
    void *eh_frame = (void *)(hdr + 4 + off);
    void *sym = NULL;
    for (int i = 0; i < g_nlibs && !sym; i++) sym = find_symbol_in(&g_libs[i], "__register_frame_info");
    if (!sym) return;
    void (*reg)(void *, void *) = (void (*)(void *, void *))sym;
    reg(eh_frame, store[l - g_libs]);
}

static int g_skip_list[64], g_skip_n;
static void load_skip_list(void) {
    const char *s = getenv("SKIP_INIT");
    if (!s) return;
    while (*s && g_skip_n < 64) {
        g_skip_list[g_skip_n++] = (int)strtol(s, (char **)&s, 10);
        if (*s == ',') s++;
    }
}
static int should_skip_init(size_t i) {
    for (int k = 0; k < g_skip_n; k++) if ((size_t)g_skip_list[k] == i) return 1;
    return 0;
}

/* GLIBC_INIT_ORDER selects DT_INIT before the initializer array. */
static void run_inits(lib_t *l) {
    if (getenv("GLIBC_INIT_ORDER") && l->init_fn) {
        void (*fn)(void) = (void(*)(void))((char*)l->base + (l->init_fn - l->minv));
        if (getenv("SKIP_DT_INIT")) {
            printf("  %s DT_INIT = %p SKIPPED\n", l->name, (void*)fn);
        } else {
            g_phase_text = "DT_INIT";
            g_phase = 900;
            fn();
        }
    }
    if (l->init_arr && l->init_arrsz) {
        size_t n = l->init_arrsz / sizeof(uint64_t);
        uint64_t *arr = REL(l, l->init_arr);
        for (size_t i = 0; i < n; i++) {
            if (!arr[i]) continue;
            if (should_skip_init(i)) { printf("  init[%zu] = %p ... SKIPPED\n", i, (void*)arr[i]); continue; }
            void (*fn)(void) = (void(*)(void))arr[i];
            static char buf[128];
            snprintf(buf, sizeof buf, "init[%zu] of %s", i, l->name);
            g_phase_text = buf;
            g_phase = 100 + (int)i;
            fn();
        }
    }
    if (!getenv("GLIBC_INIT_ORDER") && l->init_fn) {
        void (*fn)(void) = (void(*)(void))((char*)l->base + (l->init_fn - l->minv));
        if (getenv("SKIP_DT_INIT")) {
            printf("  %s DT_INIT = %p SKIPPED\n", l->name, (void*)fn);
        } else {
            g_phase_text = "DT_INIT";
            g_phase = 900;
            fn();
        }
    }
}

/* Translate host driver paths to the driver directory exposed inside Android. */
static const char *map_driver_path(const char *path, char *buf, size_t bufsz) {
    const char *tag = "/usr/lib/wsl/drivers/";
    if (strncmp(path, tag, strlen(tag)) == 0) {
        const char *rest = path + strlen(tag);
        const char *slash = strrchr(rest, '/');
        if (slash) {
            snprintf(buf, bufsz, ACC_GUEST_RUNTIME "/wsl_drivers/%s", slash + 1);
            return buf;
        }
    }
    /* Resolve DRI drivers in the Mesa library directory. */
    if (strstr(path, "/dri/")) {
        const char *base = strrchr(path, '/');
        if (base) {
            snprintf(buf, bufsz, "%s/%s", mesa_dir(), base + 1);
            return buf;
        }
    }
    return path;
}

static void *load_so(const char *path);

/* Match complete basenames across host and container paths. */
static const char *base_of(const char *p) {
    const char *s = strrchr(p, '/');
    return s ? s + 1 : p;
}
static char g_main_handle;
static void *guest_dlopen_locked(const char *path, int flags) {
    (void)flags;
    if (!path) return &g_main_handle;
    for (int i = 0; i < g_nlibs; i++)
        if (!strcmp(base_of(g_libs[i].name), base_of(path))) {
            return &g_libs[i];
        }
    char buf[512];
    const char *real = map_driver_path(path, buf, sizeof buf);
    if (!strchr(path, '/') && real == path) {
        snprintf(buf, sizeof buf, ACC_GUEST_RUNTIME "/%s", path);
        if (access(buf, R_OK) == 0) real = buf;
        const char *md = mesa_dir();
        if (real == path && md) {
            snprintf(buf, sizeof buf, "%s/%s", md, path);
            if (access(buf, R_OK) == 0) real = buf;
        }
        if (real == path) {
            snprintf(buf, sizeof buf, ACC_GUEST_RUNTIME "/wsl_drivers/%s", path);
            if (access(buf, R_OK) == 0) real = buf;
        }
    }
    return load_so(real);
}
static void *shim_dlopen(const char *path,int flags) {
    pthread_mutex_lock(&guest_load_lock);
    void *h=guest_dlopen_locked(path,flags);
    pthread_mutex_unlock(&guest_load_lock);
    return h;
}

/* dlsym looks up exports, not arbitrary definitions in a dynamic table. */
static void *guest_export(lib_t *l, const char *name) {
    for (size_t i = 0; i < l->nsyms; ++i) {
        const Elf64_Sym *s = l->syms + i;
        unsigned bind = ELF64_ST_BIND(s->st_info), type = ELF64_ST_TYPE(s->st_info);
        unsigned vis = (s->st_other & 3u);
        if ((bind != STB_GLOBAL && bind != STB_WEAK && bind != STB_GNU_UNIQUE) ||
            (vis != STV_DEFAULT && vis != STV_PROTECTED) ||
            (type != STT_FUNC && type != STT_OBJECT && type != STT_NOTYPE) ||
            !s->st_name || s->st_name >= l->strsz || s->st_shndx == SHN_UNDEF ||
            strcmp(l->strs+s->st_name, name)) continue;
        if (s->st_shndx == SHN_ABS) return (void *)(uintptr_t)s->st_value;
        if (s->st_value >= l->minv && s->st_value-l->minv < l->mapsize)
            return (char *)l->base + (s->st_value-l->minv);
    }
    return NULL;
}
static __attribute__((noinline)) void *shim_dlsym(void *handle, const char *name) {
    int first = 0, own = -1;
    if (!name) return NULL;
    /* In the flat guest namespace, unversioned dynamic lookup cannot carry
     * a relocation index. Use the requesting object's libc ABI in this case. */
    if (!strcmp(name,"strerror_r") && (handle==RTLD_DEFAULT || handle==&g_main_handle)) {
        int i=lib_of((unsigned long)__builtin_return_address(0),NULL);
        return i>=0 && g_libs[i].needs_glibc ? (void*)strerror_r : (void*)host_posix_strerror;
    }
    if (handle == RTLD_NEXT) {
        int caller = lib_of((unsigned long)__builtin_return_address(0), NULL);
        if (caller < 0) return NULL;
        first = caller + 1;
    } else if (handle == RTLD_DEFAULT || handle == &g_main_handle) {
        void *p = shim_lookup(name);  /* same ABI overrides as PLT relocation */
        if (p) return p;
    } else {
        for (int i = 0; i < g_nlibs; ++i) if (handle == &g_libs[i]) { own = i; break; }
        if (own < 0) return NULL;
        void *p = guest_export(&g_libs[own], name);
        if (p) return p;
    }
    /* Search guest libraries in load order, then resolve remaining names through the ABI adapters. */
    for (int i = first; i < g_nlibs; ++i) if (i != own) {
        void *p = guest_export(&g_libs[i], name);
        if (p) return p;
    }
    void *p = shim_lookup(name);
    if (!p && !strcmp(name,"strerror_r")) {
        int i=lib_of((unsigned long)__builtin_return_address(0),NULL);
        return i>=0 && g_libs[i].needs_glibc ? (void*)strerror_r : (void*)host_posix_strerror;
    }
    return p ? p : dlsym(RTLD_DEFAULT, name);
}

static int g_skip_cxx_init;
static void *load_so(const char *path) {
    lib_t *l = load_elf(path);
    if (!l) { printf("  [dlopen] load_elf failed for %s\n", path); return NULL; }
    register_unwind(l);
    if (g_skip_cxx_init && (strstr(path, "libstdc++") || strstr(path, "libgcc_s"))) {
        printf("  [skip] init_array of %s\n", path);
        return l;
    }
    run_inits(l);
    return l;
}

static const char *mesa_dir(void) {
#ifdef ACC_DZN_SYSTEM
    return ACC_GUEST_RUNTIME "/mesa";
#else
    const char *d = getenv("MESA_DIR");
    return (d && *d) ? d : ACC_GUEST_RUNTIME "/mesa";
#endif
}

/* Library entry points share the mapped EGL instance and display across the EGL and GLES
 * shims. */
static void *g_ldr_egl = NULL;
static void *g_ldr_dpy = NULL;
static int   g_ldr_rc = -1000;   /* Initialization result: -1000 before the first attempt, zero on success. */

static void ldr_install_signals(void) {
    static char sigstack_mem[256 * 1024];
    stack_t ss; memset(&ss, 0, sizeof ss);
    ss.ss_sp = sigstack_mem; ss.ss_size = sizeof sigstack_mem; ss.ss_flags = 0;
    sigaltstack(&ss, NULL);
    struct sigaction sa; memset(&sa, 0, sizeof sa);
    sa.sa_sigaction = segv; sa.sa_flags = SA_SIGINFO | SA_ONSTACK;
    sigaction(SIGSEGV, &sa, NULL);
    sigaction(SIGBUS,  &sa, NULL);
    sigaction(SIGABRT, &sa, NULL);
    sigaction(SIGILL,  &sa, NULL);
    sigaction(SIGFPE,  &sa, NULL);
}

static int proc_is_zygote(void) {
    static int v = -1;
    if (v >= 0) return v;
    v = 0;
    int fd = open("/proc/self/cmdline", O_RDONLY);
    if (fd >= 0) {
        char b[256];
        ssize_t n = read(fd, b, sizeof b - 1);
        close(fd);
        if (n > 0) { b[n] = 0; if (strstr(b, "zygote")) v = 1; }
    }
    return v;
}

/* Give the UMD a writable cache location in Android processes. */
static void ensure_writable_home(void) {
    const char *h = getenv("HOME");
    if (h && *h && access(h, W_OK) == 0) return;
    if (access("/data/local/tmp/waydroid-acc/home", W_OK) != 0) mkdir("/data/local/tmp/waydroid-acc/home", 0777);
    setenv("HOME", "/data/local/tmp/waydroid-acc/home", 1);
    fprintf(stderr, "[ldr] HOME -> /data/local/tmp/waydroid-acc/home (原值 %s)\n", (h && *h) ? h : "(空)");
}

__attribute__((visibility("default"))) int glibc_ldr_init(void) {
    if (g_ldr_rc != -1000) return g_ldr_rc;
    if (proc_is_zygote()) { g_ldr_rc = -7; return g_ldr_rc; }
    ldr_logw_init();
    setvbuf(stdout, NULL, _IONBF, 0);
    ensure_writable_home();
    ldr_install_signals();
    if (env_on("SKIP_CXX_INIT")) g_skip_cxx_init = 1;
    load_skip_list();
    lib_t *dx   = load_elf(ACC_GUEST_RUNTIME "/libdxcore.so");
    if (dx)   run_inits(dx);
    lib_t *core = load_elf(ACC_GUEST_RUNTIME "/libd3d12core.so");
    if (core) run_inits(core);
    lib_t *d3d  = load_elf(ACC_GUEST_RUNTIME "/libd3d12.so");
    if (d3d)  run_inits(d3d);


    char dir[256];
    snprintf(dir, sizeof dir, "%s", mesa_dir());
    char pbuf[600];
    snprintf(pbuf, sizeof pbuf, "%s/libgallium-26.0.8.so", dir);
    if (!load_so(pbuf)) { printf("mesa: libgallium load failed\n"); g_ldr_rc = -1; return g_ldr_rc; }
    snprintf(pbuf, sizeof pbuf, "%s/libEGL.so.1.0.0", dir);
    lib_t *egl = (lib_t *)load_so(pbuf);
    if (!egl) { printf("mesa: libEGL load failed\n"); g_ldr_rc = -2; return g_ldr_rc; }
    g_ldr_egl = egl;


    void *(*getPlat)(unsigned, void *, const long *) =
        (void *(*)(unsigned, void *, const long *))find_symbol_in(egl, "eglGetPlatformDisplay");
    int (*init)(void *, int *, int *) =
        (int (*)(void *, int *, int *))find_symbol_in(egl, "eglInitialize");
    if (!getPlat || !init) { printf("mesa: egl entry missing\n"); g_ldr_rc = -3; return g_ldr_rc; }
    g_phase = 500; g_phase_text = "eglGetPlatformDisplay";
    void *dpy = getPlat(0x31DD /* EGL_PLATFORM_SURFACELESS_MESA */, NULL, NULL);
    if (!dpy) { printf("mesa: eglGetPlatformDisplay failed\n"); g_ldr_rc = -4; return g_ldr_rc; }
    int maj = 0, min = 0;
    int _ok = init(dpy, &maj, &min);
    if (!_ok) { printf("mesa: eglInitialize failed\n"); g_ldr_rc = -5; return g_ldr_rc; }
    g_ldr_dpy = dpy;
    printf("== glibc_ldr_init OK dpy=%p EGL %d.%d ==\n", dpy, maj, min);
    g_ldr_rc = 0;
    return 0;
}

__attribute__((visibility("default"))) void *glibc_ldr_display(void) {
    if (g_ldr_rc == -1000) glibc_ldr_init();
    return g_ldr_dpy;
}

__attribute__((visibility("default"))) void *glibc_ldr_proc(const char *name) {
    if (g_ldr_rc == -1000) glibc_ldr_init();
    if (g_ldr_rc == -7) return NULL;
    if (!g_ldr_egl) return NULL;
    void *f = find_symbol_in((lib_t *)g_ldr_egl, name);
    if (f) return f;
    for (int i = 0; i < g_nlibs; i++) {
        f = find_symbol_in(&g_libs[i], name);
        if (f) return f;
    }
    return NULL;
}
