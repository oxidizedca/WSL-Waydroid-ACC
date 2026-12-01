/* Android accepts the C23 0b prefix even through its legacy names. GNU
 * binaries importing the original symbol stop immediately after the '0'. */
#define G_LEGACY_PREFIX(ch,name) static const ch *name(const ch *s,int base){ \
    if(base!=0&&base!=2)return NULL;while(*s==32||((unsigned)*s-9<5))s++; \
    if(*s=='-'||*s=='+')s++;return s[0]=='0'&&(s[1]=='b'||s[1]=='B')?s+1:NULL; }
G_LEGACY_PREFIX(char,g_legacy_prefix)
G_LEGACY_PREFIX(wchar_t,g_wlegacy_prefix)
#undef G_LEGACY_PREFIX
#define G_INT(fn,type,ch,prefix) static type gi_##fn(const ch*s,ch**end,int base){ \
    const ch *p=prefix(s,base);if(p){if(end)*end=(ch*)p;return 0;}return fn(s,end,base);}
G_INT(strtol,long,char,g_legacy_prefix)
G_INT(strtoul,unsigned long,char,g_legacy_prefix)
G_INT(strtoll,long long,char,g_legacy_prefix)
G_INT(strtoull,unsigned long long,char,g_legacy_prefix)
G_INT(wcstol,long,wchar_t,g_wlegacy_prefix)
G_INT(wcstoul,unsigned long,wchar_t,g_wlegacy_prefix)
G_INT(wcstoll,long long,wchar_t,g_wlegacy_prefix)
G_INT(wcstoull,unsigned long long,wchar_t,g_wlegacy_prefix)
#undef G_INT
