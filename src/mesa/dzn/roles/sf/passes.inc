/* Record the borrowed SkSurface's output at render-pass end so it precedes the draw
 * fence, including flushes without a present transition. */
typedef struct SfObj {struct SfObj*next;uint64_t key;unsigned kind,n;struct {VkImage im;VkImageLayout layout;} at[8];} SfObj;
static SfObj *sf_objs;
enum {SF_VIEW,SF_FB,SF_PASS,SF_ACTIVE};
static SfObj* sf_obj(unsigned k,uint64_t key){for(SfObj*x=sf_objs;x;x=x->next)if(x->key==key&&x->kind==k)return x;return NULL;}
static void sf_forget(unsigned k,uint64_t key){LOCK;SfObj**x=&sf_objs;while(*x&&((*x)->key!=key||(*x)->kind!=k))x=&(*x)->next;if(*x){SfObj*z=*x;*x=z->next;free(z);}UNLOCK;}
static SfObj*sf_new(unsigned k,uint64_t key,unsigned n){SfObj*x=calloc(1,sizeof *x);if(x){x->key=key;x->kind=k;x->n=n;}return x;}
static void sf_add(SfObj*x){LOCK;x->next=sf_objs;sf_objs=x;UNLOCK;}
static VkResult sf_make_view(VkDevice d,const VkImageViewCreateInfo*i,const VkAllocationCallbacks*a,VkImageView*out){
 VkResult r=sf_view(d,i,a,out);if(r)return r;LOCK;AImageRec*rec=ah_find(i->image);int writable=rec!=NULL;UNLOCK;
 if(writable){SfObj*x=sf_new(SF_VIEW,(uint64_t)*out,1);if(!x){D(DestroyImageView)(d,*out,a);return VK_ERROR_OUT_OF_HOST_MEMORY;}x->at[0].im=i->image;sf_add(x);}return VK_SUCCESS;}
static void sf_drop_view(VkDevice d,VkImageView v,const VkAllocationCallbacks*a){sf_forget(SF_VIEW,(uint64_t)v);D(DestroyImageView)(d,v,a);}
static VkResult sf_fb(VkDevice d,const VkFramebufferCreateInfo*i,const VkAllocationCallbacks*a,VkFramebuffer*out){
 VkResult r=D(CreateFramebuffer)(d,i,a,out);if(r)return r;if(!i->pAttachments)return VK_SUCCESS;SfObj temp={0};int has=0;
 LOCK;for(unsigned j=0;j<i->attachmentCount;j++){SfObj*v=sf_obj(SF_VIEW,(uint64_t)i->pAttachments[j]);if(v){if(j>=8){UNLOCK;D(DestroyFramebuffer)(d,*out,a);return VK_ERROR_FEATURE_NOT_PRESENT;}temp.at[j].im=v->at[0].im;has=1;}}UNLOCK;
 if(has){SfObj*x=sf_new(SF_FB,(uint64_t)*out,i->attachmentCount<8?i->attachmentCount:8);if(!x){D(DestroyFramebuffer)(d,*out,a);return VK_ERROR_OUT_OF_HOST_MEMORY;}memcpy(x->at,temp.at,sizeof x->at);sf_add(x);}return VK_SUCCESS;}
static void sf_drop_fb(VkDevice d,VkFramebuffer f,const VkAllocationCallbacks*a){sf_forget(SF_FB,(uint64_t)f);D(DestroyFramebuffer)(d,f,a);}
#define SF_RP(name,info) static VkResult sf_##name(VkDevice d,const info *i,const VkAllocationCallbacks*a,VkRenderPass*out){VkResult r=D(name)(d,i,a,out);if(r)return r;SfObj*x=sf_new(SF_PASS,(uint64_t)*out,i->attachmentCount<8?i->attachmentCount:8);if(!x){D(DestroyRenderPass)(d,*out,a);return VK_ERROR_OUT_OF_HOST_MEMORY;}for(unsigned j=0;j<x->n;j++)if(i->pAttachments[j].storeOp==VK_ATTACHMENT_STORE_OP_STORE)x->at[j].layout=i->pAttachments[j].finalLayout;sf_add(x);return VK_SUCCESS;}
SF_RP(CreateRenderPass,VkRenderPassCreateInfo)
SF_RP(CreateRenderPass2,VkRenderPassCreateInfo2)
static void sf_drop_pass(VkDevice d,VkRenderPass p,const VkAllocationCallbacks*a){sf_forget(SF_PASS,(uint64_t)p);D(DestroyRenderPass)(d,p,a);}
static void sf_record_begin(VkCommandBuffer c,const VkRenderPassBeginInfo*i){
 LOCK;SfObj*f=sf_obj(SF_FB,(uint64_t)i->framebuffer),*p=sf_obj(SF_PASS,(uint64_t)i->renderPass);SfObj*x=NULL;
 if(f&&p){x=sf_new(SF_ACTIVE,(uintptr_t)c,f->n);if(x){for(unsigned j=0;j<f->n;j++){x->at[j].im=f->at[j].im;x->at[j].layout=p->at[j].layout;}}else {Rec*r=record(c);if(r)r->error=1;}}
 UNLOCK;if(x)sf_add(x);
}
static void sf_begin_pass(VkCommandBuffer c,const VkRenderPassBeginInfo*i,VkSubpassContents contents){sf_record_begin(c,i);D(CmdBeginRenderPass)(c,i,contents);}
static void sf_begin_pass2(VkCommandBuffer c,const VkRenderPassBeginInfo*i,const VkSubpassBeginInfo*b){sf_record_begin(c,i);D(CmdBeginRenderPass2)(c,i,b);}
static void sf_record_end(VkCommandBuffer c){
 LOCK;SfObj*obj=sf_obj(SF_ACTIVE,(uintptr_t)c);SfObj v;if(obj)v=*obj;UNLOCK;if(!obj)return;
 sf_forget(SF_ACTIVE,(uintptr_t)c);
 for(unsigned j=0;j<v.n;j++){if(!v.at[j].im||!v.at[j].layout)continue;LOCK;AImageRec*x=ah_find(v.at[j].im);UNLOCK;if(!x||!x->ah||x->read_only_plane)continue;
 VkImageMemoryBarrier ib={S(IMAGE_MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_MEMORY_WRITE_BIT,.dstAccessMask=VK_ACCESS_TRANSFER_READ_BIT,.oldLayout=v.at[j].layout,.newLayout=VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL,.srcQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.dstQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.image=x->im,.subresourceRange={VK_IMAGE_ASPECT_COLOR_BIT,0,1,0,1}};
 D(CmdPipelineBarrier)(c,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,0,0,NULL,0,NULL,1,&ib);
 VkBufferImageCopy cp={.imageSubresource={VK_IMAGE_ASPECT_COLOR_BIT,0,0,1},.imageExtent={x->w,x->h,1}};D(CmdCopyImageToBuffer)(c,x->im,ib.newLayout,x->down.b,1,&cp);
 ib.oldLayout=ib.newLayout;ib.newLayout=v.at[j].layout;ib.srcAccessMask=VK_ACCESS_TRANSFER_READ_BIT;ib.dstAccessMask=VK_ACCESS_MEMORY_READ_BIT|VK_ACCESS_MEMORY_WRITE_BIT;
 VkMemoryBarrier mb={S(MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT,.dstAccessMask=VK_ACCESS_HOST_READ_BIT};
 D(CmdPipelineBarrier)(c,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT|VK_PIPELINE_STAGE_HOST_BIT,0,1,&mb,0,NULL,1,&ib);track(c,x->im,1,ib.newLayout);
 }}
static void sf_end_pass(VkCommandBuffer c){D(CmdEndRenderPass)(c);sf_record_end(c);}
static void sf_end_pass2(VkCommandBuffer c,const VkSubpassEndInfo*e){D(CmdEndRenderPass2)(c,e);sf_record_end(c);}
