#define fabsl __builtin_fabsl
#define copysignl __builtin_copysignl
static long double scale80(long double x,int e) {
    long double y;
    __asm__("fscale":"=t"(y):"0"(x),"u"((long double)e));
    return y;
}
static long double rem80(long double x,long double y) {
    long double z;
    __asm__("1: fprem; fnstsw %%ax; test $0x400,%%ax; jnz 1b"
            :"=t"(z):"0"(x),"u"(y):"ax","cc");
    return z;
}
#define scalbnl scale80
#define fmodl rem80
