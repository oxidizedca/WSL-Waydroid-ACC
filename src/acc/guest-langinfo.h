/* The private loader supplies a C/POSIX locale token, not a bionic locale_t.
 * Item numbers below belong to the glibc x86-64 ABI. Some GNU items return
 * wchar_t strings; others return a word *in* the pointer, not a string. */
#define G_TIME_VALUES(X) \
 X("Sun"),X("Mon"),X("Tue"),X("Wed"),X("Thu"),X("Fri"),X("Sat"), \
 X("Sunday"),X("Monday"),X("Tuesday"),X("Wednesday"),X("Thursday"),X("Friday"),X("Saturday"), \
 X("Jan"),X("Feb"),X("Mar"),X("Apr"),X("May"),X("Jun"),X("Jul"),X("Aug"),X("Sep"),X("Oct"),X("Nov"),X("Dec"), \
 X("January"),X("February"),X("March"),X("April"),X("May"),X("June"),X("July"),X("August"),X("September"),X("October"),X("November"),X("December"), \
 X("AM"),X("PM"),X("%a %b %e %H:%M:%S %Y"),X("%m/%d/%y"),X("%H:%M:%S"),X("%I:%M:%S %p")
#define G_MB(s) s
#define G_WC(s) L##s
static char *g_nl_langinfo(int item){
    static const char *const times[]={G_TIME_VALUES(G_MB)};
    static const wchar_t *const wide[]={G_TIME_VALUES(G_WC)};
    static const wchar_t empty[101]; /* also holds lists of empty alternate digits */
    unsigned cat=(unsigned)item>>16, i=(unsigned)item&65535;
    if(cat==2 && i<44)return (char*)times[i];
    if(cat==2 && i>=52 && i<96)return (char*)wide[i-52];
    if(cat==2 && i>=0x6f && i<0x7b)return (char*)times[26+i-0x6f];
    if(cat==2 && i>=0x7b && i<0x87)return (char*)wide[26+i-0x7b];
    if(cat==2 && i>=0x87 && i<0x93)return (char*)times[14+i-0x87];
    if(cat==2 && i>=0x93 && i<0x9f)return (char*)wide[14+i-0x93];
    if(i==65535 && cat<=12 && cat!=6)return "C"; /* _NL_LOCALE_NAME */
    if(cat==4 && ((i>=7 && i<=14)||(i>=16 && i<=21)))return "\xff";
    switch(item){
    case 0x2006c:return "%a %b %e %H:%M:%S %Z %Y";
    case 0x2006d:return (char*)L"%a %b %e %H:%M:%S %Z %Y";
    case 14: case 0x2006e: case 0x10005: case 0x4002d: case 0x50004:return "ANSI_X3.4-1968";
    case 0x10000:return ".";
    case 0x10003:return (char*)(uintptr_t)L'.';
    case 0x10004: case 0x4002b: case 0x4002c: case 0x20032:return NULL;
    case 0x4000f:return "-";
    case 0x50000:return "^[yY]";
    case 0x50001:return "^[nN]";
    default:return (char*)empty;
    }
}
static char *g_nl_langinfo_l(int item,void *token){(void)token;return g_nl_langinfo(item);}
#undef G_WC
#undef G_MB
#undef G_TIME_VALUES
