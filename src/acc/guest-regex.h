#include <regex.h>
/* POSIX regex entry points. Keep the native object at a stable address;
 * re_nsub is public and must be published in the guest layout. */
typedef struct { regex_t *native; unsigned char pad[40]; size_t nsub; unsigned nosub; } guest_regex;
typedef struct { int32_t start,end; } guest_match;
_Static_assert(sizeof(guest_regex)==64 && __builtin_offsetof(guest_regex,nsub)==48,"regex ABI");
static int greg_error(int err){return err>=0&&err<=13?err:REG_BADPAT;}
static int g_regcomp(guest_regex *g,const char *pattern,int flags){
    memset(g,0,sizeof *g);
    if(flags&~15)return REG_BADPAT;
    int f=(flags&3)|((flags&4)?REG_NEWLINE:0)|((flags&8)?REG_NOSUB:0);
    regex_t *re=calloc(1,sizeof *re); if(!re)return REG_ESPACE;
    int e=regcomp(re,pattern,f); if(e){free(re);return greg_error(e);}
    g->native=re;g->nsub=re->re_nsub;g->nosub=!!(flags&8);return 0;
}
static int g_regexec(const guest_regex *g,const char *s,size_t n,guest_match *m,int flags){
    if(flags&~7)return REG_BADPAT;
    size_t count=g->nosub?0:n;
    int range=flags&4;
    if(range&&!count)count=1; /* pmatch[0] is an input even with REG_NOSUB */
    if(count&&!m)return REG_BADPAT;
    regmatch_t local[8],*h=local;
    if(count>8 && !(h=calloc(count,sizeof *h)))return REG_ESPACE;
    if(range){h[0].rm_so=m[0].start;h[0].rm_eo=m[0].end;}
    int rc=regexec(g->native,s,count,count?h:NULL,(flags&3)|(range?REG_STARTEND:0));
    if(!rc&&!g->nosub){
        for(size_t i=0;i<count;i++)if(h[i].rm_so>INT32_MAX||h[i].rm_eo>INT32_MAX){rc=REG_ESPACE;break;}
        if(!rc)for(size_t i=0;i<count;i++){m[i].start=h[i].rm_so;m[i].end=h[i].rm_eo;}
    }
    if(h!=local)free(h);
    return greg_error(rc);
}
static void g_regfree(guest_regex *g){
    if(g->native){regfree(g->native);free(g->native);g->native=NULL;}
}
static size_t g_regerror(int code,const guest_regex*g,char*b,size_t n){
    (void)g;return regerror(code>=0&&code<=13?code:REG_BADPAT,NULL,b,n);
}
