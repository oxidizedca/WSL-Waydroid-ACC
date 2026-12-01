/* Fast rejection for ordinary formats; a literal "Lf", a %% escape, or a
 * scanning character class is not a request for an x87 argument. */
#define G_FORMAT_SELECT(name,ch,seek,scan) \
static int name(const ch *s){ \
    if(!seek(s,'L'))return 0; \
    while((s=seek(s,'%'))){ \
        if(*++s=='%'){s++;continue;} \
        while(*s){unsigned c=*s++; \
            if(c=='L' && *s && *s<128 && strchr("aAeEfFgG",*s))return 1; \
            if(scan && c=='['){if(*s=='^')s++;if(*s==']')s++;while(*s&&*s!=']')s++;if(*s)s++;break;} \
            if(c>=128 || (strchr("diouxXbBaAeEfFgGcnspmCS%",c) && !(scan && c=='m')))break; \
        } \
    }return 0; \
}
