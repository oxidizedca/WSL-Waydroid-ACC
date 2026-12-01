/* Ganesh can reuse descriptors and secondary command buffers across BufferQueue
 * generations. Follow their references to refresh imported sampled images before the
 * draw. */
typedef struct {uint32_t binding, count, offset;VkDescriptorType type;} SfBinding;
typedef struct {uint32_t n,size;SfBinding b[];} SfBindings;
typedef struct SfLayout {struct SfLayout*next;VkDescriptorSetLayout key;SfBindings*bindings;} SfLayout;
typedef struct {VkImageView view;VkImageLayout layout;} SfDesc;
typedef struct SfSet {struct SfSet*next;VkDescriptorPool pool;VkDescriptorSet key;SfBindings*b;SfDesc*v;} SfSet;
static SfLayout *sf_layouts;
static SfSet *sf_sets;
static int sf_cmp_binding(const void*a,const void*b){uint32_t x=((const SfBinding*)a)->binding,y=((const SfBinding*)b)->binding;return x<y?-1:x!=y;}
static int sf_is_sampled(VkDescriptorType t){return t==VK_DESCRIPTOR_TYPE_COMBINED_IMAGE_SAMPLER||t==VK_DESCRIPTOR_TYPE_SAMPLED_IMAGE;}
static VkResult sf_layout(VkDevice d,const VkDescriptorSetLayoutCreateInfo*i,const VkAllocationCallbacks*a,VkDescriptorSetLayout*out){
 VkResult rc=D(CreateDescriptorSetLayout)(d,i,a,out);if(rc)return rc;
 unsigned has=0;for(unsigned k=0;k<i->bindingCount;k++)has|=sf_is_sampled(i->pBindings[k].descriptorType);if(!has)return VK_SUCCESS;
 size_t n=i->bindingCount;SfLayout*l=calloc(1,sizeof *l);SfBindings*b=calloc(1,sizeof *b+n*sizeof(SfBinding));if(!l||!b)goto fail;
 b->n=n;for(unsigned k=0;k<n;k++)b->b[k]=(SfBinding){.binding=i->pBindings[k].binding,.count=i->pBindings[k].descriptorCount,.type=i->pBindings[k].descriptorType};
 qsort(b->b,n,sizeof(SfBinding),sf_cmp_binding);
 for(unsigned k=0;k<n;k++){b->b[k].offset=b->size;if(sf_is_sampled(b->b[k].type)){if(UINT32_MAX-b->size<b->b[k].count)goto fail;b->size+=b->b[k].count;}}
 l->key=*out;l->bindings=b;LOCK;l->next=sf_layouts;sf_layouts=l;UNLOCK;return VK_SUCCESS;
fail:free(b);free(l);D(DestroyDescriptorSetLayout)(d,*out,a);return VK_ERROR_OUT_OF_HOST_MEMORY;
}
static void sf_drop_layout(VkDevice d,VkDescriptorSetLayout l,const VkAllocationCallbacks*a){LOCK;SfLayout**p=&sf_layouts;while(*p&&(*p)->key!=l)p=&(*p)->next;if(*p){SfLayout*x=*p;*p=x->next;free(x->bindings);free(x);}UNLOCK;D(DestroyDescriptorSetLayout)(d,l,a);}
static void sf_free_set(SfSet*s){free(s->b);free(s->v);free(s);}
static VkResult sf_alloc_sets(VkDevice d,const VkDescriptorSetAllocateInfo*i,VkDescriptorSet*out){
 /* Allocate metadata before touching a pool which might not support FREE. */
 SfSet*new=NULL;LOCK;for(unsigned j=0;j<i->descriptorSetCount;j++){SfLayout*l=sf_layouts;while(l&&l->key!=i->pSetLayouts[j])l=l->next;if(!l)continue;
 SfSet*s=calloc(1,sizeof *s);if(!s)goto oom;s->next=new;new=s;s->pool=i->descriptorPool;s->key=(VkDescriptorSet)(uintptr_t)j;
 size_t bytes=sizeof(SfBindings)+l->bindings->n*sizeof(SfBinding);s->b=malloc(bytes);s->v=calloc(l->bindings->size,sizeof *s->v);if(!s->b||(!s->v&&l->bindings->size))goto oom;memcpy(s->b,l->bindings,bytes);}
 UNLOCK;VkResult rc=D(AllocateDescriptorSets)(d,i,out);
 LOCK;while(new){SfSet*s=new;new=s->next;if(rc){sf_free_set(s);continue;}s->key=out[(uintptr_t)s->key];s->next=sf_sets;sf_sets=s;}UNLOCK;return rc;
oom:while(new){SfSet*s=new;new=s->next;sf_free_set(s);}UNLOCK;return VK_ERROR_OUT_OF_HOST_MEMORY;
}
static void sf_prune_sets(VkDescriptorPool p,unsigned n,const VkDescriptorSet*k){LOCK;SfSet**i=&sf_sets;while(*i){SfSet*s=*i;int drop=s->pool==p;if(drop&&k){unsigned j=0;while(j<n&&k[j]!=s->key)j++;drop=j<n;}if(drop){*i=s->next;sf_free_set(s);}else i=&s->next;}UNLOCK;}
static VkResult sf_free_sets(VkDevice d,VkDescriptorPool p,uint32_t n,const VkDescriptorSet*k){VkResult r=D(FreeDescriptorSets)(d,p,n,k);if(!r)sf_prune_sets(p,n,k);return r;}
static VkResult sf_reset_sets(VkDevice d,VkDescriptorPool p,VkDescriptorPoolResetFlags f){VkResult r=D(ResetDescriptorPool)(d,p,f);if(!r)sf_prune_sets(p,0,NULL);return r;}
static void sf_destroy_sets(VkDevice d,VkDescriptorPool p,const VkAllocationCallbacks*a){sf_prune_sets(p,0,NULL);D(DestroyDescriptorPool)(d,p,a);}
static SfSet*sf_find_set(VkDescriptorSet k){for(SfSet*s=sf_sets;s;s=s->next)if(s->key==k)return s;return NULL;}
static SfDesc*sf_desc(VkDescriptorSet k,uint32_t b,uint32_t e,uint32_t n){SfSet*s=sf_find_set(k);if(s)for(unsigned j=0;j<s->b->n;j++){SfBinding*z=s->b->b+j;if(z->binding==b&&sf_is_sampled(z->type)&&e<z->count&&n<=s->b->size-z->offset-e)return s->v+z->offset+e;}return NULL;}
static void sf_update_sets(VkDevice d,uint32_t nw,const VkWriteDescriptorSet*w,uint32_t nc,const VkCopyDescriptorSet*c){
 D(UpdateDescriptorSets)(d,nw,w,nc,c);LOCK;for(unsigned j=0;j<nw;j++)if(sf_is_sampled(w[j].descriptorType)){SfDesc*z=sf_desc(w[j].dstSet,w[j].dstBinding,w[j].dstArrayElement,w[j].descriptorCount);
 if(z)for(unsigned k=0;k<w[j].descriptorCount;k++)z[k]=(SfDesc){w[j].pImageInfo[k].imageView,w[j].pImageInfo[k].imageLayout};}
 for(unsigned j=0;j<nc;j++){unsigned n=c[j].descriptorCount;SfDesc*src=sf_desc(c[j].srcSet,c[j].srcBinding,c[j].srcArrayElement,n),*dst=sf_desc(c[j].dstSet,c[j].dstBinding,c[j].dstArrayElement,n);if(dst){if(src)memmove(dst,src,n*sizeof *dst);else memset(dst,0,n*sizeof *dst);}}UNLOCK;
}
static void sf_ref(Rec*r,uintptr_t key,int secondary){for(SfRef*t=r->refs;t;t=t->next)if(t->key==key&&t->secondary==secondary)return;SfRef*t=malloc(sizeof *t);if(!t){r->error=1;return;}*t=(SfRef){r->refs,key,secondary};r->refs=t;}
static void sf_bind_sets(VkCommandBuffer c,VkPipelineBindPoint pt,VkPipelineLayout lay,uint32_t first,uint32_t n,const VkDescriptorSet*sets,uint32_t nd,const uint32_t*offsets){
 D(CmdBindDescriptorSets)(c,pt,lay,first,n,sets,nd,offsets);if(pt!=VK_PIPELINE_BIND_POINT_GRAPHICS)return;
 LOCK;Rec*r=record(c);if(r){for(unsigned j=0;j<n;j++){
  unsigned ix=first+j;SfBound**pp=&r->bound;while(*pp&&(*pp)->index!=ix)pp=&(*pp)->next;
  if(!sf_find_set(sets[j])){if(*pp){SfBound*old=*pp;*pp=old->next;free(old);}continue;}
  if(!*pp){*pp=calloc(1,sizeof **pp);if(!*pp){r->error=1;break;}(*pp)->index=ix;}
  (*pp)->set=sets[j];
 }}UNLOCK;
}
static void sf_draw_refs(VkCommandBuffer c){LOCK;Rec*r=record(c);if(r)for(SfBound*b=r->bound;b;b=b->next)sf_ref(r,(uintptr_t)b->set,0);UNLOCK;}
static void sf_draw(VkCommandBuffer c,uint32_t nv,uint32_t ni,uint32_t fv,uint32_t fi){sf_draw_refs(c);D(CmdDraw)(c,nv,ni,fv,fi);}
static void sf_draw_indexed(VkCommandBuffer c,uint32_t n,uint32_t ni,uint32_t first,int32_t vo,uint32_t fi){sf_draw_refs(c);D(CmdDrawIndexed)(c,n,ni,first,vo,fi);}
static void sf_draw_indirect(VkCommandBuffer c,VkBuffer b,VkDeviceSize off,uint32_t n,uint32_t stride){sf_draw_refs(c);D(CmdDrawIndirect)(c,b,off,n,stride);}
static void sf_draw_indexed_indirect(VkCommandBuffer c,VkBuffer b,VkDeviceSize off,uint32_t n,uint32_t stride){sf_draw_refs(c);D(CmdDrawIndexedIndirect)(c,b,off,n,stride);}
static void sf_execute(VkCommandBuffer c,uint32_t n,const VkCommandBuffer*k){D(CmdExecuteCommands)(c,n,k);LOCK;Rec*r=record(c);if(r)for(unsigned j=0;j<n;j++)sf_ref(r,(uintptr_t)k[j],1);UNLOCK;}
typedef struct SfRead {struct SfRead*next;AImageRec*x;VkImageLayout layout;} SfRead;
static VkResult sf_list(Rec*r,SfRead**list,int nested){
 if(!r)return VK_SUCCESS;if(r->error)return VK_ERROR_OUT_OF_HOST_MEMORY;
 for(SfRef*t=r->refs;t;t=t->next){if(t->secondary){if(nested)return VK_ERROR_FEATURE_NOT_PRESENT;VkResult e=sf_list(record((VkCommandBuffer)t->key),list,1);if(e)return e;continue;}
 SfSet*s=sf_find_set((VkDescriptorSet)t->key);if(!s)continue;
 for(unsigned j=0;j<s->b->size;j++){SfDesc v=s->v[j];if(!v.view)continue;
 SfObj*view=sf_obj(SF_VIEW,(uint64_t)v.view);AImageRec*x=view?ah_find(view->at[0].im):NULL;
 if(!x||!x->ah||(x->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT))continue;
 if(v.layout!=VK_IMAGE_LAYOUT_SHADER_READ_ONLY_OPTIMAL&&v.layout!=VK_IMAGE_LAYOUT_GENERAL)return VK_ERROR_FEATURE_NOT_PRESENT;
 SfRead*k=*list;for(;k&&k->x!=x;k=k->next){}if(k)continue;k=malloc(sizeof *k);if(!k)return VK_ERROR_OUT_OF_HOST_MEMORY;*k=(SfRead){*list,x,v.layout};*list=k;
 }}return VK_SUCCESS;
}
static void sf_discard_reads(SfRead*l){while(l){SfRead*k=l;l=k->next;free(k);}}
static VkResult sf_gather(const VkSubmitInfo*s,SfRead**l){
 VkResult e=VK_SUCCESS;LOCK;for(unsigned j=0;j<s->commandBufferCount&&!e;j++)e=sf_list(record(s->pCommandBuffers[j]),l,0);
 /* An explicit acquire already copies its source in command order. */
 for(unsigned j=0;j<s->commandBufferCount;j++){Rec*r=record(s->pCommandBuffers[j]);for(Op*o=r?r->first:NULL;o;o=o->next)if(!o->write){SfRead**p=l;while(*p&&(*p)->x->im!=o->im)p=&(*p)->next;if(*p){SfRead*k=*p;*p=k->next;free(k);}}}
 UNLOCK;return e;
}
/* The submission fence marks the point when a refresh command buffer can be reused.
 * Concurrent users get separate workspaces. */
typedef struct SfUpload {VkCommandPool pool;VkCommandBuffer cb;VkFence done;struct SfUpload*next;} SfUpload;
static pthread_mutex_t sf_upload_lock=PTHREAD_MUTEX_INITIALIZER;
static SfUpload *sf_idle_upload,*sf_unconfirmed;
static void sf_drop_upload(SfUpload*u){if(u){if(u->done)D(DestroyFence)(dev,u->done,NULL);if(u->pool)D(DestroyCommandPool)(dev,u->pool,NULL);free(u);}}
static void sf_upload_finish(SfUpload*u,int confirmed){
 if(!u)return;
 pthread_mutex_lock(&sf_upload_lock);
 if(!confirmed){u->next=sf_unconfirmed;sf_unconfirmed=u;u=NULL;}
 else if(!sf_idle_upload){sf_idle_upload=u;u=NULL;}
 pthread_mutex_unlock(&sf_upload_lock);sf_drop_upload(u);
}
static void sf_upload_stop(void){
 sf_drop_upload(sf_idle_upload);sf_idle_upload=NULL;
 while(sf_unconfirmed){SfUpload*u=sf_unconfirmed;sf_unconfirmed=u->next;sf_drop_upload(u);}
}
static VkResult sf_record_upload(SfRead*l,SfUpload**out){
 pthread_mutex_lock(&sf_upload_lock);
 if(sf_unconfirmed){pthread_mutex_unlock(&sf_upload_lock);return VK_ERROR_DEVICE_LOST;}
 SfUpload*u=sf_idle_upload;sf_idle_upload=NULL;pthread_mutex_unlock(&sf_upload_lock);
 VkResult e;
 if(!u){u=calloc(1,sizeof(*u));if(!u)return VK_ERROR_OUT_OF_HOST_MEMORY;
   VkFenceCreateInfo fi={S(FENCE_CREATE_INFO)};
   if((e=D(CreateFence)(dev,&fi,NULL,&u->done)))goto fail;
   VkCommandPoolCreateInfo pi={S(COMMAND_POOL_CREATE_INFO),.flags=VK_COMMAND_POOL_CREATE_TRANSIENT_BIT,.queueFamilyIndex=0};
   if((e=D(CreateCommandPool)(dev,&pi,NULL,&u->pool)))goto fail;
   VkCommandBufferAllocateInfo ai={S(COMMAND_BUFFER_ALLOCATE_INFO),.commandPool=u->pool,.level=VK_COMMAND_BUFFER_LEVEL_PRIMARY,.commandBufferCount=1};
   if((e=D(AllocateCommandBuffers)(dev,&ai,&u->cb)))goto fail;
 }else if((e=D(ResetFences)(dev,1,&u->done)) || (e=D(ResetCommandPool)(dev,u->pool,0)))goto fail;
 VkCommandBuffer c=u->cb;
 VkCommandBufferBeginInfo bi={S(COMMAND_BUFFER_BEGIN_INFO),.flags=VK_COMMAND_BUFFER_USAGE_ONE_TIME_SUBMIT_BIT};
 if((e=D(BeginCommandBuffer)(c,&bi)))goto fail;
 /* sf_gather de-duplicates dedicated imported images. Each has independent
  * upload storage. Keep both dependency scopes; record them per group
  * rather than alternating copy and draw transitions for every input. */
 while(l){
   SfRead *reads[16];VkImageMemoryBarrier bars[16];uint32_t n=0;
   for(;l && n<16;l=l->next,n++){
     AImageRec *x=l->x;if((e=cp_rows(x,0)))goto fail;reads[n]=l;
     bars[n]=(VkImageMemoryBarrier){S(IMAGE_MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_MEMORY_READ_BIT,.dstAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT,.oldLayout=VK_IMAGE_LAYOUT_UNDEFINED,.newLayout=VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL,.srcQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.dstQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.image=x->im,.subresourceRange={VK_IMAGE_ASPECT_COLOR_BIT,0,1,0,1}};
   }
   D(CmdPipelineBarrier)(c,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,0,0,NULL,0,NULL,n,bars);
   for(uint32_t j=0;j<n;j++){
     AImageRec *x=reads[j]->x;VkImageMemoryBarrier *b=&bars[j];
     VkBufferImageCopy cp={.bufferOffset=x->offset,.imageSubresource={VK_IMAGE_ASPECT_COLOR_BIT,0,0,1},.imageExtent={x->w,x->h,1}};
     D(CmdCopyBufferToImage)(c,x->up.b,x->im,b->newLayout,1,&cp);
     b->oldLayout=b->newLayout;b->newLayout=reads[j]->layout;
     b->srcAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT;b->dstAccessMask=VK_ACCESS_SHADER_READ_BIT;
   }
   D(CmdPipelineBarrier)(c,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_PIPELINE_STAGE_ALL_GRAPHICS_BIT,0,0,NULL,0,NULL,n,bars);
 }
 if((e=D(EndCommandBuffer)(c)))goto fail;
 *out=u;return VK_SUCCESS;
fail:sf_drop_upload(u);return e;
}
static VkResult sf_draw_submit(VkQueue q,const VkSubmitInfo*s,VkSubmitInfo t){
 SfRead*l=NULL;SfUpload*u=NULL;VkResult e=sf_gather(s,&l);
 if(!e&&l)e=sf_record_upload(l,&u);sf_discard_reads(l);if(e)return e;
 t.commandBufferCount=s->commandBufferCount;
 VkSubmitInfo batch[2]={{S(SUBMIT_INFO)},t};batch[0].commandBufferCount=1;
 if(u)batch[0].pCommandBuffers=&u->cb;
 e=D(QueueSubmit)(q,u?2:1,batch+(u?0:1),u?u->done:VK_NULL_HANDLE);
 if(e){sf_upload_finish(u,0);return e;}
 // Wait for the upload and the actual draw, not another idle marker. Keep
 // CPU writeback and publication after confirmed completion of this batch.
 e=u?D(WaitForFences)(dev,1,&u->done,VK_TRUE,UINT64_MAX):D(QueueWaitIdle)(q);sf_upload_finish(u,e==VK_SUCCESS);return e;
}
