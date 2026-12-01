/* SysV AMD64: both libcs use the same va_list layout, but an x87 argument
 * is always on the stack. A bionic binary128 may instead be in an XMM slot.
 * For formats with a long double, build a new all-stack va_list. No caller
 * storage is modified, including for positional/repeated conversions. */
enum g_argkind { GA_NONE,GA_I,GA_U,GA_L,GA_UL,GA_LL,GA_ULL,GA_D,GA_P,GA_X };
struct g_argv { unsigned gp,fp; char *stack,*regs; };
_Static_assert(sizeof(va_list)==sizeof(struct g_argv),"x86-64 SysV va_list");
struct g_format {const char *s;const wchar_t *w;};
static unsigned g_fc(struct g_format f,size_t i){return f.s?(unsigned char)f.s[i]:(unsigned)f.w[i];}
static int g_digit(unsigned c){return c>='0'&&c<='9';}
static size_t g_position(struct g_format f,size_t *i){
    size_t j=*i,n=0;while(g_digit(g_fc(f,j))){unsigned v=g_fc(f,j++)-'0'; if(n>(SIZE_MAX-v)/10)n=SIZE_MAX;else n=n*10+v;}
    if(j!=*i&&g_fc(f,j)=='$'){*i=j+1;return n?n:SIZE_MAX;}return 0;
}
static int g_arg(enum g_argkind *types,size_t cap,size_t *next,size_t *last,size_t at,enum g_argkind k){
    if(!at)at=++*next;
    if(at>cap || (types[at] && types[at]!=k))return -1;
    if(at>*last)*last=at;types[at]=k;return 0;
}
static int g_types(struct g_format f,enum g_argkind *t,size_t cap,size_t *last){
    size_t next=0;
    for(size_t i=0;g_fc(f,i);){
        if(g_fc(f,i++)!='%')continue;
        if(g_fc(f,i)=='%'){i++;continue;}
        size_t at=g_position(f,&i);
        while(g_fc(f,i)&&g_fc(f,i)<128&&strchr("-+ #0'I",g_fc(f,i)))i++;
        for(int part=0;part<2;part++){
            if(part){if(g_fc(f,i)!='.')break;i++;}
            if(g_fc(f,i)=='*'){i++;size_t p=g_position(f,&i);if(g_arg(t,cap,&next,last,p,GA_I))return -1;}
            else while(g_digit(g_fc(f,i)))i++;
        }
        unsigned m=g_fc(f,i);
        if(m&&m<128&&strchr("hlLjztq",m)){
            i++;if((m=='h'||m=='l')&&g_fc(f,i)==m){i++;m=m=='h'?'H':'q';}
        } else m=0;
        unsigned c=g_fc(f,i++);if(!c||c>=128)return -1;
        enum g_argkind k;
        if(strchr("aAeEfFgG",c)) k=m=='L'?GA_X:GA_D;
        else if(strchr("pcsSCn",c)) k=(c=='c'||c=='C')?GA_I:GA_P;
        else if(strchr("diouxXbB",c)){
            int u=!strchr("di",c);
            k=m=='q'?(u?GA_ULL:GA_LL):(m=='l'||m=='j'||m=='t'||m=='z')?(u?GA_UL:GA_L):(u?GA_U:GA_I);
        } else if(c=='m'||c=='%')continue;else return -1;
        if(g_arg(t,cap,&next,last,at,k))return -1;
    }return 0;
}
struct g_repack { char *heap; va_list ap; };
/* Convert the explicit integer bit and 63 fraction bits, preserving signed
 * zero, subnormals, infinities and the significant bits of NaN payloads. */
static __uint128_t g_quad(const unsigned char *v){
    uint64_t sig;uint16_t se;memcpy(&sig,v,8);memcpy(&se,v+8,2);
    unsigned exp=se&0x7fff;if(!exp && (sig>>63))exp=1;
    return ((__uint128_t)((se&0x8000)|exp)<<112)|((__uint128_t)(sig&INT64_MAX)<<49);
}
#include "guest-format-select.h"
G_FORMAT_SELECT(g_output80,char,strchr,0)
G_FORMAT_SELECT(g_woutput80,wchar_t,wcschr,0)
#undef G_FORMAT_SELECT
static int g_pack(struct g_repack *r,struct g_format f,va_list src){
    const char *s=f.s;const wchar_t *w=f.w;
    int has=s?g_output80(s):g_woutput80(w);
    if(!has){va_copy(r->ap,src);return 0;}
    size_t cap=s?strlen(s):wcslen(w),last=0;
    enum g_argkind local[32]={0},*t=cap<32?local:calloc(cap+1,sizeof *t);
    if(!t)return -1;
    int ret=-1;
    if(g_types(f,t,cap,&last)||last>SIZE_MAX/16){errno=EINVAL;goto done;}
    if(!last){va_copy(r->ap,src);ret=0;goto done;}
    r->heap=calloc(last,16); if(!r->heap)goto done;
    va_list a;va_copy(a,src);size_t off=0;
    for(size_t i=1;i<=last;i++){
        uint64_t q=0;
        switch(t[i]){
        case GA_I:q=va_arg(a,int);break;case GA_U:q=va_arg(a,unsigned);break;
        case GA_L:q=va_arg(a,long);break;case GA_UL:q=va_arg(a,unsigned long);break;
        case GA_LL:q=va_arg(a,long long);break;case GA_ULL:q=va_arg(a,unsigned long long);break;
        case GA_P:q=(uintptr_t)va_arg(a,void*);break;
        case GA_D:{double x=va_arg(a,double);memcpy(&q,&x,8);break;}
        case GA_X:{
            struct g_argv in;memcpy(&in,a,sizeof in);
            unsigned char *v=(void*)(((uintptr_t)in.stack+15)&~(uintptr_t)15);
            __uint128_t x=g_quad(v);in.stack=(char*)v+16;memcpy(a,&in,sizeof in);
            off=(off+15)&~(size_t)15;memcpy(r->heap+off,&x,16);off+=16;continue;
        }
        default:errno=EINVAL;goto endargs;
        }
        memcpy(r->heap+off,&q,8);off+=8;
    }
    {struct g_argv out={48,176,r->heap,NULL};memcpy(r->ap,&out,sizeof out);ret=0;}
endargs:va_end(a);
done:if(t!=local)free(t);if(ret){free(r->heap);r->heap=NULL;}return ret;
}
#define G_RENDER(expr) do {struct g_repack r={0};if(g_pack(&r,fmt,ap))return -1;int result=(expr);va_end(r.ap);free(r.heap);return result;}while(0)
static int gf_vsnprintf(char*s,size_t n,const char*f,va_list ap){struct g_format fmt={.s=f};G_RENDER(vsnprintf(s,n,f,r.ap));}
static int gf_vsprintf(char*s,const char*f,va_list ap){struct g_format fmt={.s=f};G_RENDER(vsprintf(s,f,r.ap));}
static int gf_vasprintf(char**s,const char*f,va_list ap){struct g_format fmt={.s=f};G_RENDER(vasprintf(s,f,r.ap));}
static int gf_vfprintf(FILE*s,const char*f,va_list ap){struct g_format fmt={.s=f};G_RENDER(vfprintf(s,f,r.ap));}
static int gf_vswprintf(wchar_t*s,size_t n,const wchar_t*f,va_list ap){struct g_format fmt={.w=f};G_RENDER(vswprintf(s,n,f,r.ap));}
#undef G_RENDER
#define G_VAR(call) do {va_list a;va_start(a,f);int ret=call;va_end(a);return ret;}while(0)
static int gf_snprintf(char*s,size_t n,const char*f,...){G_VAR(gf_vsnprintf(s,n,f,a));}
static int gf_sprintf(char*s,const char*f,...){G_VAR(gf_vsprintf(s,f,a));}
static int gf_swprintf(wchar_t*s,size_t n,const wchar_t*f,...){G_VAR(gf_vswprintf(s,n,f,a));}
static int gf_vsnprintf_chk(char*s,size_t n,int flag,size_t cap,const char*f,va_list ap){(void)flag;if(n>cap)abort();return gf_vsnprintf(s,n,f,ap);}
static int gf_snprintf_chk(char*s,size_t n,int flag,size_t cap,const char*f,...){G_VAR(gf_vsnprintf_chk(s,n,flag,cap,f,a));}
static int gf_sprintf_chk(char*s,int flag,size_t cap,const char*f,...){(void)flag;va_list a;va_start(a,f);int n=cap==SIZE_MAX?gf_vsprintf(s,f,a):gf_vsnprintf(s,cap,f,a);va_end(a);if(n>=0&&(size_t)n>=cap)abort();return n;}
static int gf_swprintf_chk(wchar_t*s,size_t n,int flag,size_t cap,const wchar_t*f,...){(void)flag;if(n>cap)abort();G_VAR(gf_vswprintf(s,n,f,a));}
static int gf_vsprintf_chk(char*s,int flag,size_t cap,const char*f,va_list ap){(void)flag;if(cap==SIZE_MAX)return gf_vsprintf(s,f,ap);int n=gf_vsnprintf(s,cap,f,ap);if(n>=0&&(size_t)n>=cap)abort();return n;}
static int gf_asprintf(char**s,const char*f,...){G_VAR(gf_vasprintf(s,f,a));}
static int gf_printf(const char*f,...){G_VAR(gf_vfprintf(stdout,f,a));}
static int gf_vprintf(const char*f,va_list ap){return gf_vfprintf(stdout,f,ap);}
#undef G_VAR
