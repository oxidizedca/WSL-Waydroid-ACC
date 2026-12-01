typedef struct Op{VkImage im;VkImageLayout layout;int write;struct Op *next;}Op;
typedef struct SfRef{struct SfRef*next;uintptr_t key;int secondary;}SfRef;
typedef struct SfBound{struct SfBound*next;unsigned index;VkDescriptorSet set;}SfBound;
typedef struct Rec{SfBound*bound;SfRef*refs;VkCommandBuffer cb;VkCommandPool pool;Op *first,**tail;int error;struct Rec*next;}Rec;
static Rec *records;
static void clear_ops(Rec*r){while(r->bound){SfBound*b=r->bound;r->bound=b->next;free(b);}while(r->refs){SfRef*t=r->refs;r->refs=t->next;free(t);}while(r->first){Op*t=r->first;r->first=t->next;free(t);}r->tail=&r->first;r->error=0;}
static Rec*record(VkCommandBuffer c){for(Rec*r=records;r;r=r->next)if(r->cb==c)return r;return NULL;}
static VkResult ah_cbs(VkDevice d,const VkCommandBufferAllocateInfo*i,VkCommandBuffer*out){
 VkResult e=D(AllocateCommandBuffers)(d,i,out);if(e)return e;
 Rec*new=0;for(unsigned j=0;j<i->commandBufferCount;j++){Rec*r=calloc(1,sizeof *r);if(!r){while(new){r=new;new=r->next;free(r);}D(FreeCommandBuffers)(d,i->commandPool,i->commandBufferCount,out);return VK_ERROR_OUT_OF_HOST_MEMORY;}r->cb=out[j];r->pool=i->commandPool;r->tail=&r->first;r->next=new;new=r;}
 LOCK;while(new){Rec*r=new;new=r->next;r->next=records;records=r;}UNLOCK;return VK_SUCCESS;
}
static void forget(VkCommandPool p,VkCommandBuffer c){Rec**i=&records;while(*i){Rec*r=*i;if((c?r->cb==c:r->pool==p)){*i=r->next;clear_ops(r);free(r);}else i=&r->next;}}
static void ah_fc(VkDevice d,VkCommandPool p,unsigned n,const VkCommandBuffer*c){LOCK;for(unsigned i=0;i<n;i++)forget(p,c[i]);UNLOCK;D(FreeCommandBuffers)(d,p,n,c);}
static void ah_dp(VkDevice d,VkCommandPool p,const VkAllocationCallbacks*a){LOCK;forget(p,0);UNLOCK;D(DestroyCommandPool)(d,p,a);}
static VkResult ah_begin(VkCommandBuffer c,const VkCommandBufferBeginInfo*i){LOCK;Rec*r=record(c);if(r)clear_ops(r);UNLOCK;return D(BeginCommandBuffer)(c,i);}
static void track(VkCommandBuffer c,VkImage im,int write,VkImageLayout layout){LOCK;Rec*r=record(c);if(r){Op*t=calloc(1,sizeof *t);if(!t)r->error=1;else{t->im=im;t->layout=layout;t->write=write;*r->tail=t;r->tail=&t->next;}}UNLOCK;}
static void ah_bar(VkCommandBuffer c,VkPipelineStageFlags ss,VkPipelineStageFlags ds,VkDependencyFlags f,uint32_t nm,const VkMemoryBarrier*m,uint32_t nb,const VkBufferMemoryBarrier*b,uint32_t ni,const VkImageMemoryBarrier*is){
 PFN_vkCmdPipelineBarrier bar=D(CmdPipelineBarrier);
 if(!ni){bar(c,ss,ds,f,nm,m,nb,b,0,0);return;}
 if(nm||nb)bar(c,ss,ds,f,nm,m,nb,b,0,0);
 for(unsigned j=0;j<ni;j++){
 VkImageMemoryBarrier v=is[j];int release=v.dstQueueFamilyIndex==VK_QUEUE_FAMILY_EXTERNAL||v.dstQueueFamilyIndex==VK_QUEUE_FAMILY_FOREIGN_EXT;
 int acq=v.srcQueueFamilyIndex==VK_QUEUE_FAMILY_EXTERNAL||v.srcQueueFamilyIndex==VK_QUEUE_FAMILY_FOREIGN_EXT;
 AImageRec*x=0;if(release||acq){LOCK;x=ah_find(v.image);UNLOCK;}
 if(!x||!x->ah){bar(c,ss,ds,f,0,0,0,0,1,&v);continue;}
 v.srcQueueFamilyIndex=v.dstQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED;

#ifdef DZN_HWUI_SHARED
 if(x->snapshot.key){
   /* The producer keeps its working image across acquire so partial redraws retain
    * their contents. Consumers read the published snapshots. */
   bar(c,ss,ds,f,0,0,0,0,1,&v);track(c,x->im,release,v.newLayout);continue;
 }
#endif
 if(release&&x->read_only_plane){
   bar(c,ss,ds,f,0,NULL,0,NULL,1,&v);continue;
 }
 VkImageLayout layout=v.newLayout;VkAccessFlags dest=v.dstAccessMask;
 v.newLayout=release?VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL:VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL;
 v.dstAccessMask=release?VK_ACCESS_TRANSFER_READ_BIT:VK_ACCESS_TRANSFER_WRITE_BIT;
 bar(c,ss,VK_PIPELINE_STAGE_TRANSFER_BIT,0,0,0,0,0,1,&v);
 VkBufferImageCopy cp={.imageSubresource={VK_IMAGE_ASPECT_COLOR_BIT,0,0,1},.imageExtent={x->w,x->h,1}};
 cp.bufferOffset=release?0:x->offset;
 if(release)D(CmdCopyImageToBuffer)(c,x->im,v.newLayout,x->down.b,1,&cp);else D(CmdCopyBufferToImage)(c,x->up.b,x->im,v.newLayout,1,&cp);
 v.oldLayout=v.newLayout;v.newLayout=layout;v.srcAccessMask=v.dstAccessMask;v.dstAccessMask=dest;
 VkMemoryBarrier mem={S(MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT,.dstAccessMask=VK_ACCESS_HOST_READ_BIT};
 bar(c,VK_PIPELINE_STAGE_TRANSFER_BIT,ds|VK_PIPELINE_STAGE_HOST_BIT,0,release,release?&mem:NULL,0,0,1,&v);track(c,x->im,release,layout);
 }}
static VkResult cp_rows(AImageRec*x,int write){
 if(x->plane.map){
 /* A sampled image is an input; its producer retains the authoritative pixels. */
 if(write&&!(x->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT))return VK_SUCCESS;
 return sf_rows(&x->plane,write,write?x->down.ptr:x->up.ptr,x->w,x->h);}
 AHardwareBuffer_Desc b;AHardwareBuffer_describe(x->ah,&b);if(b.stride<x->w)return BAD;void*p;
 int rc=AHardwareBuffer_lock(x->ah,write?AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN:AHARDWAREBUFFER_USAGE_CPU_READ_OFTEN,-1,NULL,&p);
 if(rc){LOG("AHB lock write=%d usage=%llx rc=%d",write,(unsigned long long)b.usage,rc);return BAD;}
 for(unsigned y=0;y<x->h;y++){char*row=(char*)p+(size_t)y*b.stride*4;size_t off=(size_t)y*x->w*4;if(write)memcpy(row,(char*)x->down.ptr+off,(size_t)x->w*4);else memcpy((char*)x->up.ptr+off,row,(size_t)x->w*4);}
 return AHardwareBuffer_unlock(x->ah,NULL)?BAD:VK_SUCCESS;
}
/* A mirror failure after submission leaves the input waits consumed. Mark this device's
 * submission state before returning the error. */
static int mirror_failed;
static VkResult op_failure(int pass,VkResult e){
 if(pass!=1)return e;
 __atomic_store_n(&mirror_failed,1,__ATOMIC_RELEASE);return VK_ERROR_DEVICE_LOST;
}
static VkResult ops(const VkSubmitInfo*s,int pass,int *count){
 /* Copy keys under the registry lock, then release it before gralloc and queue
  * operations. The caller owns the submitted command buffers and their resources. */
 for(unsigned j=0;j<s->commandBufferCount;j++){LOCK;Rec*r=record(s->pCommandBuffers[j]);Op*op=r?r->first:0;int err=r&&r->error;UNLOCK;if(err)return op_failure(pass,VK_ERROR_OUT_OF_HOST_MEMORY);
 for(;op;op=op->next){(*count)++;if(pass!=op->write)continue;LOCK;AImageRec*x=ah_find(op->im);UNLOCK;if(!x||!x->ah)return op_failure(pass,BAD);VkResult e=cp_rows(x,pass);if(e)return op_failure(pass,e);}}
 return VK_SUCCESS;
}
#ifdef DZN_HWUI_SHARED
/* Publish from batches with one final release per image; its position identifies the
 * completed generation. */
static int classify(const VkSubmitInfo*s){
 int shared=0,staged=0;
 for(uint32_t i=0;i<s->commandBufferCount;i++){Rec*r=record(s->pCommandBuffers[i]);
 for(Op*o=r?r->first:NULL;o;o=o->next){AImageRec*x=ah_find(o->im);if(!x)return -1;
 if(!x->snapshot.key){staged++;continue;}shared++;
 if(o->write)for(uint32_t j=i;j<s->commandBufferCount;j++){Rec*z=record(s->pCommandBuffers[j]);
 for(Op*y=j==i?o->next:(z?z->first:NULL);y;y=y->next)if(y->im==o->im)return -1;}
 }}
 return shared?(staged?-1:1):0;
}
static VkResult window_submit(VkQueue q,const VkSubmitInfo*s,VkFence fence){
 if(s->pNext)return VK_ERROR_FEATURE_NOT_PRESENT;
 VkSubmitInfo cmd=*s;cmd.signalSemaphoreCount=0;
 VkResult r=D(QueueSubmit)(q,1,&cmd,0);if(r)return r;
 for(uint32_t i=0;i<s->commandBufferCount;i++){LOCK;Rec*z=record(s->pCommandBuffers[i]);Op*o=z?z->first:NULL;UNLOCK;
 for(;o;o=o->next)if(o->write){
 LOCK;AImageRec*x=ah_find(o->im);UNLOCK;
 int consumed=0,uncertain=0;VkSubmitInfo empty={S(SUBMIT_INFO)};
 r=share_snapshot(&x->snapshot,q,empty,&consumed,&uncertain,o->layout,1);
 if(r){LOG("HWUI share failed rc=%d uncertain=%d",r,uncertain);return VK_ERROR_DEVICE_LOST;}
 }}
 /* The host ACK confirms publication. HWUI reacquires the AHB separately through
  * BufferQueue; keep that acquire wait on the command submission. */
 VkSubmitInfo done={S(SUBMIT_INFO),.signalSemaphoreCount=s->signalSemaphoreCount,.pSignalSemaphores=s->pSignalSemaphores};
 return (done.signalSemaphoreCount||fence)?D(QueueSubmit)(q,1,&done,fence):VK_SUCCESS;
}
#endif
#include "passes.inc"
#include "sampled.inc"
static VkResult publish_targets(VkQueue q,const VkSubmitInfo*s){
 for(unsigned j=0;j<s->commandBufferCount;j++){LOCK;Rec*z=record(s->pCommandBuffers[j]);Op*first=z?z->first:NULL;UNLOCK;
 for(Op*o=first;o;o=o->next){if(!o->write)continue;LOCK;AImageRec*x=ah_find(o->im);UNLOCK;if(!x||!x->target.key)continue;
 int newer=0;for(unsigned k=j;k<s->commandBufferCount&&!newer;k++){LOCK;Rec*y=record(s->pCommandBuffers[k]);Op*t=k==j?o->next:(y?y->first:NULL);UNLOCK;for(;t;t=t->next)if(t->im==o->im){newer=1;break;}}if(newer)continue;
 /* Retire the previous generation as part of publishing the final write to this target. */
 int consumed=0,uncertain=0;VkSubmitInfo empty={S(SUBMIT_INFO)};VkResult e=share_snapshot(&x->target,q,empty,&consumed,&uncertain,o->layout,2);
 if(uncertain||e==VK_ERROR_DEVICE_LOST)return e;/* other failures: current synchronized plane is already valid */
 }}return VK_SUCCESS;}
static VkResult ah_submit(VkQueue q,unsigned n,const VkSubmitInfo*s,VkFence fence){
 if(__atomic_load_n(&mirror_failed,__ATOMIC_ACQUIRE))return VK_ERROR_DEVICE_LOST;
 PFN_vkQueueSubmit submit=D(QueueSubmit);if(!n)return submit(q,n,s,fence);
 for(unsigned a=0;a<n;a++){VkFence last=a+1==n?fence:0;int count=0;VkResult e=ops(s+a,-1,&count);if(e)return e;
 if(!count){LOCK;for(unsigned j=0;j<s[a].commandBufferCount;j++){Rec*r=record(s[a].pCommandBuffers[j]);if(r&&r->refs){count=1;break;}}UNLOCK;}
 if(!count){if((e=submit(q,1,s+a,last)))return e;continue;}
#ifdef DZN_HWUI_SHARED
 LOCK;int kind=classify(s+a);UNLOCK;
 if(kind<0)return VK_ERROR_FEATURE_NOT_PRESENT;
 if(kind){if((e=window_submit(q,s+a,last)))return e;continue;}
#endif
 /* This path handles legacy submits with binary semaphores; chained submit structures
  * return VK_ERROR_FEATURE_NOT_PRESENT. */
 if(s[a].pNext)return VK_ERROR_FEATURE_NOT_PRESENT;
 VkSubmitInfo t=s[a];t.signalSemaphoreCount=0;t.commandBufferCount=0;
 if(t.waitSemaphoreCount){if((e=submit(q,1,&t,0))||(e=D(QueueWaitIdle)(q)))return e;}
 t.waitSemaphoreCount=0;
 if((e=ops(s+a,0,&count)))return e;
 t.commandBufferCount=s[a].commandBufferCount;
 if((e=sf_draw_submit(q,s+a,t))||(e=ops(s+a,1,&count)))return e;
 if((e=publish_targets(q,s+a)))return e;
 t.commandBufferCount=0;t.signalSemaphoreCount=s[a].signalSemaphoreCount;
 if((e=submit(q,1,&t,last)))return e;
 }return VK_SUCCESS;
}

static PFN_vkVoidFunction ah_entry(const char*n){
#define AH(k,f) if(!strcmp(n,"vk"#k))return (PFN_vkVoidFunction)f
 AH(CreateDescriptorSetLayout,sf_layout);AH(DestroyDescriptorSetLayout,sf_drop_layout);AH(AllocateDescriptorSets,sf_alloc_sets);AH(FreeDescriptorSets,sf_free_sets);AH(ResetDescriptorPool,sf_reset_sets);AH(DestroyDescriptorPool,sf_destroy_sets);AH(UpdateDescriptorSets,sf_update_sets);AH(CmdBindDescriptorSets,sf_bind_sets);AH(CmdExecuteCommands,sf_execute);AH(CmdDraw,sf_draw);AH(CmdDrawIndexed,sf_draw_indexed);AH(CmdDrawIndirect,sf_draw_indirect);AH(CmdDrawIndexedIndirect,sf_draw_indexed_indirect);
 AH(CreateSamplerYcbcrConversion,sf_conv);AH(CreateSamplerYcbcrConversionKHR,sf_conv);AH(DestroySamplerYcbcrConversion,sf_dc);AH(DestroySamplerYcbcrConversionKHR,sf_dc);AH(CreateSampler,sf_sampler);AH(CreateImageView,sf_make_view);AH(DestroyImageView,sf_drop_view);AH(CreateFramebuffer,sf_fb);AH(DestroyFramebuffer,sf_drop_fb);
 AH(CreateRenderPass,sf_CreateRenderPass);AH(CreateRenderPass2,sf_CreateRenderPass2);AH(CreateRenderPass2KHR,sf_CreateRenderPass2);AH(DestroyRenderPass,sf_drop_pass);
 AH(CmdBeginRenderPass,sf_begin_pass);AH(CmdBeginRenderPass2,sf_begin_pass2);AH(CmdBeginRenderPass2KHR,sf_begin_pass2);AH(CmdEndRenderPass,sf_end_pass);AH(CmdEndRenderPass2,sf_end_pass2);AH(CmdEndRenderPass2KHR,sf_end_pass2);AH(GetPhysicalDeviceImageFormatProperties2,ah_query);AH(GetPhysicalDeviceImageFormatProperties2KHR,ah_query);AH(GetAndroidHardwareBufferPropertiesANDROID,ah_properties);AH(GetMemoryAndroidHardwareBufferANDROID,ah_get);AH(CreateImage,ah_create);AH(DestroyImage,ah_destroy);AH(AllocateMemory,ah_alloc);AH(CmdPipelineBarrier,ah_bar);AH(QueueSubmit,ah_submit);AH(BeginCommandBuffer,ah_begin);AH(AllocateCommandBuffers,ah_cbs);AH(FreeCommandBuffers,ah_fc);AH(DestroyCommandPool,ah_dp);return 0;
}

