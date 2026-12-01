/* Linux x86-64 glibc addrinfo has addr before canonname (bionic: reversed). */
#include <netdb.h>
typedef struct guest_ai {
    int flags, family, socktype, protocol;
    socklen_t addrlen;
    struct sockaddr *addr;
    char *canon;
    struct guest_ai *next;
} guest_ai;
_Static_assert(sizeof(guest_ai)==48 && __builtin_offsetof(guest_ai,addr)==24,"addrinfo ABI");
static const int gai_flags[][2]={{1,AI_PASSIVE},{2,AI_CANONNAME},{4,AI_NUMERICHOST},
    {8,AI_V4MAPPED},{16,AI_ALL},{32,AI_ADDRCONFIG},{1024,AI_NUMERICSERV}};
static const int gni_flags[][2]={{1,NI_NUMERICHOST},{2,NI_NUMERICSERV},{4,NI_NOFQDN},{8,NI_NAMEREQD},{16,NI_DGRAM}};
static const int gai_errors[][2]={{0,0},{-1,EAI_BADFLAGS},{-2,EAI_NONAME},{-3,EAI_AGAIN},
    {-4,EAI_FAIL},{-5,EAI_NODATA},{-6,EAI_FAMILY},{-7,EAI_SOCKTYPE},{-8,EAI_SERVICE},
    {-9,EAI_ADDRFAMILY},{-10,EAI_MEMORY},{-11,EAI_SYSTEM},{-12,EAI_OVERFLOW}};
static int gai_bits(int v,const int (*map)[2],size_t n,int reverse) {
    int result=0;
    for(size_t i=0;i<n;i++)if(v&map[i][reverse]){v&=~map[i][reverse];result|=map[i][!reverse];}
    return v&&!reverse?-1:result;
}
static int gai_guest_err(int h){
    for(size_t i=0;i<sizeof gai_errors/sizeof *gai_errors;i++)if(gai_errors[i][1]==h)return gai_errors[i][0];
    return h==EAI_BADHINTS?-1:-4;
}
static const char *g_gai_strerror(int e){
    for(size_t i=0;i<sizeof gai_errors/sizeof *gai_errors;i++)if(gai_errors[i][0]==e)return gai_strerror(gai_errors[i][1]);
    return "Unknown address resolution error";
}
static void g_freeaddrinfo(guest_ai *p){
    while(p){guest_ai *next=p->next;free(p);p=next;}
}
static int g_getaddrinfo(const char *node,const char *service,const guest_ai *hints,guest_ai **out){
    struct addrinfo h={0},*list=NULL; guest_ai *head=NULL,**tail=&head;
    int flags=hints?hints->flags:(8|32); /* glibc defaults for NULL hints */
    h.ai_flags=gai_bits(flags,gai_flags,sizeof gai_flags/sizeof *gai_flags,0);
    if(h.ai_flags<0)return -1;
    if(hints){h.ai_family=hints->family;h.ai_socktype=hints->socktype;h.ai_protocol=hints->protocol;}
    int rc=getaddrinfo(node,service,&h,&list);
    if(rc)return gai_guest_err(rc);
    for(const struct addrinfo *p=list;p;p=p->ai_next){
        size_t n=p->ai_addrlen, z=p->ai_canonname?strlen(p->ai_canonname)+1:0,total;
        if(__builtin_add_overflow(sizeof(guest_ai)+n,z,&total)){rc=-10;break;}
        guest_ai *g=calloc(1,total); if(!g){rc=-10;break;}
        g->family=p->ai_family;g->socktype=p->ai_socktype;g->protocol=p->ai_protocol;
        g->flags=gai_bits(p->ai_flags,gai_flags,sizeof gai_flags/sizeof *gai_flags,1);
        g->addrlen=n;char *payload=(char*)(g+1);
        if(p->ai_addr){g->addr=(struct sockaddr*)payload;memcpy(payload,p->ai_addr,n);}
        if(z){g->canon=payload+n;memcpy(g->canon,p->ai_canonname,z);}
        *tail=g;tail=&g->next;
    }
    freeaddrinfo(list);
    if(rc)g_freeaddrinfo(head);else *out=head;
    return rc;
}
static int g_getnameinfo(const struct sockaddr *sa,socklen_t len,char *host,socklen_t hn,
                         char *serv,socklen_t sn,int flags){
    int f=gai_bits(flags,gni_flags,sizeof gni_flags/sizeof *gni_flags,0);
    if(f<0)return -1;
    return gai_guest_err(getnameinfo(sa,len,host,hn,serv,sn,f));
}
