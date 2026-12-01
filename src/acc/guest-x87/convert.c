/* Compile ONLY this translation unit with -mlong-double-80. No bionic
 * function accepting/returning long double may be called from here. */
#include <float.h>
#include <stdint.h>
#include <stddef.h>
#include <limits.h>
#include <errno.h>
#include <math.h>
_Static_assert(LDBL_MANT_DIG==64 && LDBL_MAX_EXP==16384,"SysV x87 required");
struct cursor { const char *bytes; const wchar_t *wide; size_t pos; };
static int shgetc(struct cursor *f) {
    if(f->wide) { uint32_t c=f->wide[f->pos++]; return c<128 ? (int)c : 255; }
    return (unsigned char)f->bytes[f->pos++];
}
#define shlim(f,n) ((f)->pos=0)
#define shunget(f) (--(f)->pos)
static int isspace(int c) { return c==32 || ((unsigned)c-9<5); }
#include "math80.h"
#include "floatscan.inc"
static long double read80(struct cursor *f) {
    int prev=errno;
    long double x=scan(f,2,1);
    if(!f->pos) errno=prev; /* glibc C locale: no conversion, no EINVAL */
    return x;
}
long double guest_strtold(const char *s,char **end) {
    struct cursor f={.bytes=s}; long double x=read80(&f);
    if(end)*end=(char*)s+f.pos;
    return x;
}
long double guest_wcstold(const wchar_t *s,wchar_t **end) {
    struct cursor f={.wide=s}; long double x=read80(&f);
    if(end)*end=(wchar_t*)s+f.pos;
    return x;
}
long double guest_strtold_l(const char *s,char **e,void *loc){(void)loc;return guest_strtold(s,e);}
long double guest_wcstold_l(const wchar_t *s,wchar_t **e,void *loc){(void)loc;return guest_wcstold(s,e);}
long double guest_frexpl(long double x,int *e) {
    union {long double x; struct {uint64_t frac; uint16_t se;} b;} u={.x=x};
    int exp=u.b.se&0x7fff;
    if(!exp && u.b.frac) {
        u.x=x*0x1p64L; exp=(u.b.se&0x7fff)-64;
    } else if(!exp || exp==0x7fff) { *e=0; return x; }
    *e=exp-16382;u.b.se=(u.b.se&0x8000)|16382;
    return u.x;
}
