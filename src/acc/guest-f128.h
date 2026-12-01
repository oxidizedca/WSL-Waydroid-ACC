#include <float.h>
/* Android x86-64 long double uses IEEE binary128 in an SSE register, like
 * glibc _Float128 (NOT glibc long double). Keep conversion in bionic. */
_Static_assert(sizeof(long double)==16 && LDBL_MANT_DIG==113 && LDBL_MAX_EXP==16384,"binary128 required");
static int g_strfromf128(char *s,size_t size,const char *fmt,long double value){
    if(*fmt++!='%'){errno=EINVAL;return -1;}
    int prec=-1;
    if(*fmt=='.'){
        ++fmt;prec=0;
        while(*fmt>='0'&&*fmt<='9'){
            int digit=*fmt++-'0';if(prec>(INT_MAX-digit)/10){errno=EOVERFLOW;return -1;}
            prec=prec*10+digit;
        }
    }
    if(!*fmt||!strchr("aAeEfFgG",*fmt)||fmt[1]){errno=EINVAL;return -1;}
    char f[]="%.*Lg";f[4]=*fmt;
    return snprintf(s,size,f,prec,value);
}
