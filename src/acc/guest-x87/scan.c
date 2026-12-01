#define _GNU_SOURCE
#include <stdint.h>
#include <stddef.h>
#include <limits.h>
#include <errno.h>
#include <float.h>
#include <math.h>
#include <stdio.h>
#include <wchar.h>
#include <stdarg.h>
#include <stdlib.h>
#include <string.h>
struct cursor {const unsigned char *str;FILE *file;size_t n,limit;int last,c23;};
static void shlim(struct cursor *f,size_t n){f->limit=n;f->n=0;f->last=EOF;}
static size_t shcnt(struct cursor *f){return f->n;}
static int shgetc(struct cursor *f){
    int c=EOF;
    if(!f->limit || f->n<f->limit){
        if(f->file)c=getc_unlocked(f->file);else if(*f->str)c=*f->str++;
    }
    if(c!=EOF)f->n++;
    return f->last=c;
}
static void shunget(struct cursor *f){
    if(f->last==EOF)return;
    if(f->file)ungetc(f->last,f->file);else f->str--;
    f->n--;f->last=EOF;
}
static int isspace(int c){return c==32 || (unsigned)c-9<5;}
static int isdigit(int c){return (unsigned)c-'0'<10;}
#include "math80.h"
#include "floatscan.inc"
#include "intscan.inc"
#include "scan-fields.inc"
#include "../guest-format-select.h"
G_FORMAT_SELECT(needs80,char,strchr,1)
#undef G_FORMAT_SELECT
/* The C99 %i symbol does not accept C23 binary literals. */
static int legacy_auto_base(const char *s){
    if(!strchr(s,'i'))return 0;
    while((s=strchr(s,'%'))){
        if(*++s=='%'){s++;continue;}
        while(*s){
            unsigned c=(unsigned char)*s++;
            if(c=='i')return 1;
            if(c=='['){if(*s=='^')s++;if(*s==']')s++;while(*s&&*s!=']')s++;if(*s)s++;break;}
            if(strchr("douxXbBaAeEfFgGcnspCS%",c))break;
        }
    }return 0;
}
int guest_vscan(FILE *file,const char *str,const char *fmt,va_list ap,int c23){
    if(!needs80(fmt) && (c23 || !legacy_auto_base(fmt)))return file?vfscanf(file,fmt,ap):vsscanf(str,fmt,ap);
    struct cursor f={.str=(const unsigned char*)str,.file=file,.c23=c23};
    if(file)flockfile(file);
    va_list args;va_copy(args,ap);int n=scan_fields(&f,fmt,args);va_end(args);
    if(file)funlockfile(file);return n;
}
