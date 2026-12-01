/* Track compute bindings per command buffer. An ASTC upload that borrows compute state
 * uses this record to replay the application's bindings. */
#include <pthread.h>
#define MAX_SET 8
#define MAX_DYN 8
#define MAX_PC 32
/* Preserve the original range and its ordered dynamic offsets. Splitting
 * offsets per set would require descriptor layout metadata. live marks the
 * slots for which this call is still the last writer; replay in bind order. */
typedef struct {unsigned first,count,nd,live;VkDescriptorSet sets[MAX_SET];uint32_t offs[MAX_SET*MAX_DYN];} Bound;
typedef struct {VkCommandBuffer c;VkPipeline pipe;VkPipelineLayout layout;Bound binds[MAX_SET];unsigned nbind;uint32_t values[MAX_PC],valid;int unsupported;} Record;
static pthread_mutex_t lock=PTHREAD_MUTEX_INITIALIZER;static Record slots[32];
static Record*lookup(VkCommandBuffer c){for(unsigned i=0;i<32;i++)if(slots[i].c==c)return slots+i;return NULL;}
static void reset_record(VkCommandBuffer c){pthread_mutex_lock(&lock);Record*s=lookup(c);if(s)memset(s,0,sizeof *s);pthread_mutex_unlock(&lock);}
static VkResult begin_cb(VkCommandBuffer c,const VkCommandBufferBeginInfo*b){
 VkResult rc=F(BeginCommandBuffer)(c,b);if(!rc){pthread_mutex_lock(&lock);Record*s=lookup(c);if(!s)s=lookup(VK_NULL_HANDLE);if(!s){fprintf(stderr,"offscreen recording limit\n");abort();}*s=(Record){.c=c};pthread_mutex_unlock(&lock);}return rc;}
static VkResult end_cb(VkCommandBuffer c){VkResult r=F(EndCommandBuffer)(c);reset_record(c);return r;}
static void use_layout(Record*s,VkPipelineLayout l){if(s->layout&&s->layout!=l)s->unsupported=1;s->layout=l;}
static void bind_pipe(VkCommandBuffer c,VkPipelineBindPoint b,VkPipeline p){F(CmdBindPipeline)(c,b,p);if(b!=VK_PIPELINE_BIND_POINT_COMPUTE)return;pthread_mutex_lock(&lock);Record*s=lookup(c);if(s)s->pipe=p;pthread_mutex_unlock(&lock);}
static void bind_sets(VkCommandBuffer c,VkPipelineBindPoint b,VkPipelineLayout l,uint32_t first,uint32_t n,const VkDescriptorSet*sets,uint32_t nd,const uint32_t*offsets){
 F(CmdBindDescriptorSets)(c,b,l,first,n,sets,nd,offsets);if(b!=VK_PIPELINE_BIND_POINT_COMPUTE)return;
 pthread_mutex_lock(&lock);Record*s=lookup(c);if(s){use_layout(s,l);
   if(!n||first>=MAX_SET||n>MAX_SET-first||nd>MAX_SET*MAX_DYN)s->unsupported=1;
   else if(!s->unsupported){
     unsigned mask=((1u<<n)-1u)<<first,keep=0;
     for(unsigned i=0;i<s->nbind;i++){
       Bound *old=&s->binds[i];old->live&=~mask;
       if(old->live){if(i!=keep)s->binds[keep]=*old;keep++;}
     }
     /* At most MAX_SET-n old calls survive: their live slots are disjoint. */
     Bound*x=&s->binds[keep];x->first=first;x->count=n;x->nd=nd;x->live=mask;
     memcpy(x->sets,sets,n*sizeof(*sets));if(nd)memcpy(x->offs,offsets,nd*sizeof(*offsets));
     s->nbind=keep+1;
   }}pthread_mutex_unlock(&lock);}
static void push(VkCommandBuffer c,VkPipelineLayout l,VkShaderStageFlags stages,uint32_t off,uint32_t len,const void*v){
 F(CmdPushConstants)(c,l,stages,off,len,v);if(!(stages&VK_SHADER_STAGE_COMPUTE_BIT))return;pthread_mutex_lock(&lock);Record*s=lookup(c);if(s){use_layout(s,l);if(stages!=VK_SHADER_STAGE_COMPUTE_BIT||off>4*MAX_PC||len>4*MAX_PC-off||(off|len)%4)s->unsupported=1;else{memcpy((char*)s->values+off,v,len);for(unsigned i=off/4;i<(off+len)/4;i++)s->valid|=1u<<i;}}pthread_mutex_unlock(&lock);}
static void restore(VkCommandBuffer c){pthread_mutex_lock(&lock);Record*s=lookup(c);if(!s||s->unsupported){fprintf(stderr,"outside offscreen compute state scope\n");abort();}Record x=*s;pthread_mutex_unlock(&lock);
 if(x.pipe)F(CmdBindPipeline)(c,VK_PIPELINE_BIND_POINT_COMPUTE,x.pipe);
 for(unsigned i=0;i<x.nbind;i++){Bound*b=&x.binds[i];F(CmdBindDescriptorSets)(c,VK_PIPELINE_BIND_POINT_COMPUTE,x.layout,b->first,b->count,b->sets,b->nd,b->nd?b->offs:NULL);}
 for(unsigned i=0;i<MAX_PC;){if(!(x.valid&(1u<<i))){i++;continue;}unsigned start=i++;while(i<MAX_PC&&(x.valid&(1u<<i)))i++;F(CmdPushConstants)(c,x.layout,VK_SHADER_STAGE_COMPUTE_BIT,4*start,4*(i-start),x.values+start);}
}
