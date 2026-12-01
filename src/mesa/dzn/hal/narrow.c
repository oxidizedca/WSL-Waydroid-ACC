/* Track ASTC image resources for a single Vulkan device and dispatch the block decoder on
 * upload. */
#include <hardware/hwvulkan.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include "blobs.h"
#define S(x) .sType=VK_STRUCTURE_TYPE_##x
#define F(x) ((PFN_vk##x)nextdp(dev,"vk"#x))
#define P(x) ((PFN_vk##x)nextip(inst,"vk"#x))
#define A VK_FORMAT_ASTC_4x4_UNORM_BLOCK
#define BACK VK_FORMAT_R16G16B16A16_SFLOAT
/* Keep format selection, partition tables and compute variants in lockstep. */
typedef struct {unsigned bw,bh,is_srgb; const uint32_t *lut,*shader; size_t lutlen,shaderlen;} AstcVariant;
#define ENTRY(w,h,s) {w,h,s,lut##w##x##h,dec##w##x##h##s,sizeof lut##w##x##h,sizeof dec##w##x##h##s}
#define ROW(w,h) {ENTRY(w,h,0),ENTRY(w,h,1)},
static const AstcVariant variants[][2]={ASTC_FOOTPRINTS(ROW)};
static const AstcVariant *variant(VkFormat f){
 if(f>=A && f<=VK_FORMAT_ASTC_12x12_SRGB_BLOCK){unsigned i=f-A;return &variants[i/2][i%2];}
 if(f>=VK_FORMAT_ASTC_4x4_SFLOAT_BLOCK && f<=VK_FORMAT_ASTC_12x12_SFLOAT_BLOCK)
   return &variants[f-VK_FORMAT_ASTC_4x4_SFLOAT_BLOCK][0]; /* linear FP16 decoder supports HDR endpoints */
 return NULL;
}
static unsigned block(VkFormat f){const AstcVariant *v=variant(f);return v?v->bw:0;}
static int srgb(VkFormat f){const AstcVariant *v=variant(f);return v&&v->is_srgb;}
static VkFormat backing(VkFormat f){return srgb(f)?VK_FORMAT_R8G8B8A8_SRGB:BACK;}
#define CAP (VK_IMAGE_USAGE_SAMPLED_BIT|VK_IMAGE_USAGE_TRANSFER_DST_BIT|VK_IMAGE_USAGE_TRANSFER_SRC_BIT)
static PFN_vkGetInstanceProcAddr nextip;static PFN_vkGetDeviceProcAddr nextdp;static VkDevice dev;static VkInstance inst;static VkDeviceSize ssbo_limit;static VkPhysicalDeviceMemoryProperties mp;
typedef struct{VkBuffer b;VkDeviceMemory m;} B;
typedef struct Image {struct Image*next;VkImage im;B raw,tmp,lut;VkDescriptorSetLayout sl;VkPipelineLayout pl;VkPipeline pipe;VkDescriptorPool pool;VkDescriptorSet set;unsigned w,h,bw,bh,levels,layers;VkFormat fmt;} Image;
#include <pthread.h>
static Image*images;static pthread_mutex_t imlock=PTHREAD_MUTEX_INITIALIZER;
static Image*find_image(VkImage im,int unlink){pthread_mutex_lock(&imlock); Image**p=&images;while(*p&&(*p)->im!=im)p=&(*p)->next;Image*i=*p;if(i&&unlink)*p=i->next;pthread_mutex_unlock(&imlock);return i;}
static void publish(Image*i){pthread_mutex_lock(&imlock);i->next=images;images=i;pthread_mutex_unlock(&imlock);}

#define TRY(y) do{rc=(y);if(rc!=VK_SUCCESS)goto fail;}while(0)
static VkResult buf(B*b,VkDeviceSize size,VkBufferUsageFlags u,int cpu){
 VkBufferCreateInfo c={S(BUFFER_CREATE_INFO),.size=size,.usage=u};VkResult rc=F(CreateBuffer)(dev,&c,NULL,&b->b);if(rc)return rc;VkMemoryRequirements mr;F(GetBufferMemoryRequirements)(dev,b->b,&mr);unsigned need=cpu?VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT:VK_MEMORY_PROPERTY_DEVICE_LOCAL_BIT;
 for(unsigned i=0;i<mp.memoryTypeCount;i++)if((mr.memoryTypeBits&(1u<<i))&&(mp.memoryTypes[i].propertyFlags&need)==need){VkMemoryAllocateInfo ai={S(MEMORY_ALLOCATE_INFO),.allocationSize=mr.size,.memoryTypeIndex=i};rc=F(AllocateMemory)(dev,&ai,NULL,&b->m);if(!rc)rc=F(BindBufferMemory)(dev,b->b,b->m,0);return rc;}return VK_ERROR_OUT_OF_DEVICE_MEMORY;}
static void dropB(B*b){if(b->b)F(DestroyBuffer)(dev,b->b,NULL);if(b->m)F(FreeMemory)(dev,b->m,NULL);}
static void finish(Image*f){if(f->pool)F(DestroyDescriptorPool)(dev,f->pool,NULL);if(f->pipe)F(DestroyPipeline)(dev,f->pipe,NULL);if(f->pl)F(DestroyPipelineLayout)(dev,f->pl,NULL);if(f->sl)F(DestroyDescriptorSetLayout)(dev,f->sl,NULL);dropB(&f->raw);dropB(&f->tmp);dropB(&f->lut);}
static unsigned dim(unsigned v,unsigned l){v>>=l;return v?v:1;}
static unsigned up(unsigned n,unsigned d){return (n+d-1)/d;}
static unsigned start(Image*f,unsigned l){unsigned s=0;for(unsigned i=0;i<l;i++)s+=up(dim(f->w,i),f->bw)*up(dim(f->h,i),f->bh);return s;}
static VkDeviceSize rawsize(Image*f){return 16ull*f->layers*start(f,f->levels);}
static VkResult setup(Image*f){
 const AstcVariant *v=variant(f->fmt);if(!v)return VK_ERROR_FORMAT_NOT_SUPPORTED;
 if(rawsize(f)>ssbo_limit || (VkDeviceSize)f->w*f->h*(v->is_srgb?4:8)>ssbo_limit)return VK_ERROR_OUT_OF_DEVICE_MEMORY;
 const uint32_t *lutwords=v->lut,*decodewords=v->shader;size_t lutlen=v->lutlen,declen=v->shaderlen;
 VkResult rc;VkShaderModule mod=0;TRY(buf(&f->raw,rawsize(f),VK_BUFFER_USAGE_STORAGE_BUFFER_BIT|VK_BUFFER_USAGE_TRANSFER_SRC_BIT|VK_BUFFER_USAGE_TRANSFER_DST_BIT,0));TRY(buf(&f->tmp,(VkDeviceSize)f->w*f->h*(srgb(f->fmt)?4:8),VK_BUFFER_USAGE_STORAGE_BUFFER_BIT|VK_BUFFER_USAGE_TRANSFER_SRC_BIT,0));TRY(buf(&f->lut,lutlen,VK_BUFFER_USAGE_STORAGE_BUFFER_BIT,1));
 void*p;TRY(F(MapMemory)(dev,f->lut.m,0,VK_WHOLE_SIZE,0,&p));memcpy(p,lutwords,lutlen);VkMappedMemoryRange mr={S(MAPPED_MEMORY_RANGE),.memory=f->lut.m,.size=VK_WHOLE_SIZE};rc=F(FlushMappedMemoryRanges)(dev,1,&mr);F(UnmapMemory)(dev,f->lut.m);if(rc)goto fail;
 VkDescriptorSetLayoutBinding bs[3];for(unsigned i=0;i<3;i++)bs[i]=(VkDescriptorSetLayoutBinding){.binding=i,.descriptorType=VK_DESCRIPTOR_TYPE_STORAGE_BUFFER,.descriptorCount=1,.stageFlags=VK_SHADER_STAGE_COMPUTE_BIT};VkDescriptorSetLayoutCreateInfo sc={S(DESCRIPTOR_SET_LAYOUT_CREATE_INFO),.bindingCount=3,.pBindings=bs};TRY(F(CreateDescriptorSetLayout)(dev,&sc,NULL,&f->sl));VkPushConstantRange push={VK_SHADER_STAGE_COMPUTE_BIT,0,16};VkPipelineLayoutCreateInfo lc={S(PIPELINE_LAYOUT_CREATE_INFO),.setLayoutCount=1,.pSetLayouts=&f->sl,.pushConstantRangeCount=1,.pPushConstantRanges=&push};TRY(F(CreatePipelineLayout)(dev,&lc,NULL,&f->pl));VkShaderModuleCreateInfo sm={S(SHADER_MODULE_CREATE_INFO),.codeSize=declen,.pCode=decodewords};TRY(F(CreateShaderModule)(dev,&sm,NULL,&mod));VkComputePipelineCreateInfo ci={S(COMPUTE_PIPELINE_CREATE_INFO),.stage={S(PIPELINE_SHADER_STAGE_CREATE_INFO),.stage=VK_SHADER_STAGE_COMPUTE_BIT,.module=mod,.pName="main"},.layout=f->pl};TRY(F(CreateComputePipelines)(dev,0,1,&ci,NULL,&f->pipe));
 VkDescriptorPoolSize ps={VK_DESCRIPTOR_TYPE_STORAGE_BUFFER,3};VkDescriptorPoolCreateInfo pc={S(DESCRIPTOR_POOL_CREATE_INFO),.maxSets=1,.poolSizeCount=1,.pPoolSizes=&ps};TRY(F(CreateDescriptorPool)(dev,&pc,NULL,&f->pool));VkDescriptorSetAllocateInfo ai={S(DESCRIPTOR_SET_ALLOCATE_INFO),.descriptorPool=f->pool,.descriptorSetCount=1,.pSetLayouts=&f->sl};TRY(F(AllocateDescriptorSets)(dev,&ai,&f->set));VkDescriptorBufferInfo infos[]={{f->raw.b,0,VK_WHOLE_SIZE},{f->tmp.b,0,VK_WHOLE_SIZE},{f->lut.b,0,VK_WHOLE_SIZE}};VkWriteDescriptorSet wr[3];for(unsigned i=0;i<3;i++)wr[i]=(VkWriteDescriptorSet){S(WRITE_DESCRIPTOR_SET),.dstSet=f->set,.dstBinding=i,.descriptorCount=1,.descriptorType=VK_DESCRIPTOR_TYPE_STORAGE_BUFFER,.pBufferInfo=infos+i};F(UpdateDescriptorSets)(dev,3,wr,0,NULL);
fail:if(mod)F(DestroyShaderModule)(dev,mod,NULL);return rc;}
static int shape(VkImageType type,VkImageTiling tiling,VkImageUsageFlags u,VkImageCreateFlags flags){return type==VK_IMAGE_TYPE_2D&&tiling==VK_IMAGE_TILING_OPTIMAL&&u&&!(u&~CAP)&&!(flags&~VK_IMAGE_CREATE_CUBE_COMPATIBLE_BIT);}
static VkResult props(VkPhysicalDevice pd,VkFormat fmt,VkImageType type,VkImageTiling ti,VkImageUsageFlags u,VkImageCreateFlags flags,VkImageFormatProperties*out){
 if(!block(fmt))return P(GetPhysicalDeviceImageFormatProperties)(pd,fmt,type,ti,u,flags,out);memset(out,0,sizeof *out);if(!shape(type,ti,u,flags))return VK_ERROR_FORMAT_NOT_SUPPORTED;
 VkResult rc=P(GetPhysicalDeviceImageFormatProperties)(pd,backing(fmt),type,ti,u|VK_IMAGE_USAGE_TRANSFER_DST_BIT,flags,out);if(!rc){out->maxExtent=(VkExtent3D){4096,4096,1};out->maxMipLevels=13;if(out->maxArrayLayers>2048)out->maxArrayLayers=2048;out->sampleCounts=1;}return rc;}
static VkResult mkdev(VkPhysicalDevice pd,const VkDeviceCreateInfo*c,const VkAllocationCallbacks*a,VkDevice*out){VkResult rc=P(CreateDevice)(pd,c,a,out);if(!rc){dev=*out;VkPhysicalDeviceProperties prop;P(GetPhysicalDeviceProperties)(pd,&prop);ssbo_limit=prop.limits.maxStorageBufferRange;P(GetPhysicalDeviceMemoryProperties)(pd,&mp);}return rc;}
static VkResult mk(VkDevice d,const VkImageCreateInfo*c,const VkAllocationCallbacks*a,VkImage*out){if(!block(c->format))return F(CreateImage)(d,c,a,out);
 if(!shape(c->imageType,c->tiling,c->usage,c->flags)||c->pNext||c->extent.depth!=1||(!c->mipLevels||c->mipLevels>13)||(!c->arrayLayers||c->arrayLayers>2048)||c->samples!=1||c->extent.width>4096||c->extent.height>4096)return VK_ERROR_FORMAT_NOT_SUPPORTED;Image*f=calloc(1,sizeof *f);if(!f)return VK_ERROR_OUT_OF_HOST_MEMORY;
 VkImageCreateInfo back=*c;back.format=backing(c->format);back.usage|=VK_IMAGE_USAGE_TRANSFER_DST_BIT;VkResult rc=F(CreateImage)(d,&back,a,&f->im);if(rc){free(f);return rc;}f->fmt=c->format;f->bw=variant(f->fmt)->bw;f->bh=variant(f->fmt)->bh;f->layers=c->arrayLayers;f->levels=c->mipLevels;f->w=c->extent.width;f->h=c->extent.height;rc=setup(f);if(rc){finish(f);F(DestroyImage)(d,f->im,a);free(f);return rc;}publish(f);*out=f->im;return VK_SUCCESS;}
static void destroy(VkDevice d,VkImage im,const VkAllocationCallbacks*a){Image*f=find_image(im,1);if(f){finish(f);free(f);}F(DestroyImage)(d,im,a);}
static VkResult view(VkDevice d,const VkImageViewCreateInfo*c,const VkAllocationCallbacks*a,VkImageView*out){Image*f=find_image(c->image,0);if(!f)return F(CreateImageView)(d,c,a,out);if(c->format!=f->fmt)return VK_ERROR_FORMAT_NOT_SUPPORTED;VkImageViewCreateInfo v=*c;v.format=backing(f->fmt);return F(CreateImageView)(d,&v,a,out);}
static void mb(VkCommandBuffer c,VkPipelineStageFlags st,VkAccessFlags ac,VkPipelineStageFlags dt,VkAccessFlags da){VkMemoryBarrier b={S(MEMORY_BARRIER),.srcAccessMask=ac,.dstAccessMask=da};F(CmdPipelineBarrier)(c,st,dt,0,1,&b,0,NULL,0,NULL);}
#include "shadow.inc"
typedef struct{unsigned x,y,cols,rows,pitch,bufpitch,base,w,h;} Region;
/* Tight raw shadow per layer, mip-major within each layer. The buffer side
 * independently follows Vulkan's (possibly padded) row and layer strides. */
static Region getreg(Image*f,const VkBufferImageCopy*r,unsigned layer){
 unsigned l=r->imageSubresource.mipLevel,x=r->imageOffset.x,y=r->imageOffset.y,w=r->imageExtent.width,h=r->imageExtent.height;
 if(l>=f->levels||layer>=f->layers||r->imageSubresource.aspectMask!=VK_IMAGE_ASPECT_COLOR_BIT||r->imageOffset.z||r->imageExtent.depth!=1||!w||!h)abort();
 unsigned mw=dim(f->w,l),mh=dim(f->h,l),bw=f->bw,bh=f->bh;
 if(x>mw||y>mh||w>mw-x||h>mh-y||x%bw||y%bh||(w%bw&&w!=mw-x)||(h%bh&&h!=mh-y)||(r->bufferRowLength&&(r->bufferRowLength<w||r->bufferRowLength%bw))||(r->bufferImageHeight&&(r->bufferImageHeight<h||r->bufferImageHeight%bh)))abort();
 unsigned pitch=up(mw,bw);return (Region){x,y,up(w,bw),up(h,bh),pitch,r->bufferRowLength?r->bufferRowLength/bw:up(w,bw),layer*start(f,f->levels)+start(f,l)+y/bh*pitch+x/bw,w,h};
}
static VkDeviceSize offset_for_layer(const VkBufferImageCopy *r,Image*f,Region v,unsigned i){
 return r->bufferOffset+16ull*i*v.bufpitch*(r->bufferImageHeight?r->bufferImageHeight/f->bh:v.rows);
}
static void blockcopy(VkCommandBuffer c,Image*f,VkBuffer user,VkDeviceSize offset,Region v,int isup){
 for(unsigned y=0;y<v.rows;){unsigned nr=v.cols==v.pitch&&v.cols==v.bufpitch?v.rows:1;VkDeviceSize u=offset+16ull*y*v.bufpitch,sh=16ull*(v.base+y*v.pitch);VkBufferCopy cp={isup?u:sh,isup?sh:u,16ull*v.cols*nr};F(CmdCopyBuffer)(c,isup?user:f->raw.b,isup?f->raw.b:user,1,&cp);y+=nr;}
}
/* Keep the compressed blocks for transfer reads. For each destination layer,
 * decode the updated rectangle into staging and copy its pixels to the backing
 * image. Restore the caller's compute bindings after recording the last copy. */
static void upload(VkCommandBuffer c,VkBuffer src,VkImage im,VkImageLayout layout,uint32_t n,const VkBufferImageCopy*r){
 Image*f=find_image(im,0);if(!f){F(CmdCopyBufferToImage)(c,src,im,layout,n,r);return;}
 for(unsigned i=0;i<n;i++)for(unsigned j=0;j<r[i].imageSubresource.layerCount;j++){unsigned layer=r[i].imageSubresource.baseArrayLayer+j;Region v=getreg(f,r+i,layer);
 mb(c,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,VK_ACCESS_MEMORY_WRITE_BIT|VK_ACCESS_MEMORY_READ_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_ACCESS_TRANSFER_READ_BIT|VK_ACCESS_TRANSFER_WRITE_BIT);
 blockcopy(c,f,src,offset_for_layer(r+i,f,v,j),v,1);mb(c,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_ACCESS_TRANSFER_WRITE_BIT|VK_ACCESS_TRANSFER_READ_BIT,VK_PIPELINE_STAGE_COMPUTE_SHADER_BIT,VK_ACCESS_SHADER_READ_BIT|VK_ACCESS_SHADER_WRITE_BIT);
 F(CmdBindPipeline)(c,VK_PIPELINE_BIND_POINT_COMPUTE,f->pipe);F(CmdBindDescriptorSets)(c,VK_PIPELINE_BIND_POINT_COMPUTE,f->pl,0,1,&f->set,0,NULL);
 unsigned dims[]={v.w,v.h,v.base,v.pitch};F(CmdPushConstants)(c,f->pl,VK_SHADER_STAGE_COMPUTE_BIT,0,16,dims);F(CmdDispatch)(c,up(v.w,f->bw*2),up(v.h,f->bh*2),1);
 mb(c,VK_PIPELINE_STAGE_COMPUTE_SHADER_BIT,VK_ACCESS_SHADER_WRITE_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_ACCESS_TRANSFER_READ_BIT);VkBufferImageCopy copy=r[i];copy.bufferRowLength=copy.bufferImageHeight=0;copy.bufferOffset=0;copy.imageSubresource.baseArrayLayer=layer;copy.imageSubresource.layerCount=1;F(CmdCopyBufferToImage)(c,f->tmp.b,im,layout,1,&copy);}
 restore(c);
}
static void readblocks(VkCommandBuffer c,VkImage im,VkImageLayout layout,VkBuffer dst,uint32_t n,const VkBufferImageCopy*r){Image*f=find_image(im,0);if(!f){F(CmdCopyImageToBuffer)(c,im,layout,dst,n,r);return;}mb(c,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,VK_ACCESS_MEMORY_WRITE_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_ACCESS_TRANSFER_READ_BIT);for(unsigned i=0;i<n;i++)for(unsigned j=0;j<r[i].imageSubresource.layerCount;j++){Region v=getreg(f,r+i,r[i].imageSubresource.baseArrayLayer+j);blockcopy(c,f,dst,offset_for_layer(r+i,f,v,j),v,0);}}
static void fmtprops(VkPhysicalDevice pd,VkFormat fmt,VkFormatProperties*out){P(GetPhysicalDeviceFormatProperties)(pd,fmt,out);if(block(fmt))*out=(VkFormatProperties){.optimalTilingFeatures=VK_FORMAT_FEATURE_SAMPLED_IMAGE_BIT|VK_FORMAT_FEATURE_SAMPLED_IMAGE_FILTER_LINEAR_BIT|VK_FORMAT_FEATURE_TRANSFER_SRC_BIT|VK_FORMAT_FEATURE_TRANSFER_DST_BIT};}
static void fmtprops2(VkPhysicalDevice pd,VkFormat fmt,VkFormatProperties2*out){P(GetPhysicalDeviceFormatProperties2)(pd,fmt,out);if(block(fmt))fmtprops(pd,fmt,&out->formatProperties);}
static VkResult props2(VkPhysicalDevice pd,const VkPhysicalDeviceImageFormatInfo2*c,VkImageFormatProperties2*out){if(!block(c->format))return P(GetPhysicalDeviceImageFormatProperties2)(pd,c,out);if(c->pNext||out->pNext)return VK_ERROR_FORMAT_NOT_SUPPORTED;return props(pd,c->format,c->type,c->tiling,c->usage,c->flags,&out->imageFormatProperties);}
#define RET(n,v) if(!strcmp(name,"vk"#n))return (PFN_vkVoidFunction)v
static PFN_vkVoidFunction deviceproc(VkDevice d,const char*name);
static PFN_vkVoidFunction intercept(const char*name,PFN_vkVoidFunction base){if(!base)return NULL;RET(BeginCommandBuffer,begin_cb);RET(EndCommandBuffer,end_cb);RET(CmdBindPipeline,bind_pipe);RET(CmdBindDescriptorSets,bind_sets);RET(CmdPushConstants,push);RET(GetDeviceProcAddr,deviceproc);RET(CreateDevice,mkdev);RET(GetPhysicalDeviceFormatProperties,fmtprops);RET(GetPhysicalDeviceFormatProperties2,fmtprops2);RET(GetPhysicalDeviceImageFormatProperties2,props2);RET(GetPhysicalDeviceImageFormatProperties,props);RET(CreateImage,mk);RET(DestroyImage,destroy);RET(CreateImageView,view);RET(CmdCopyBufferToImage,upload);RET(CmdCopyImageToBuffer,readblocks);return base;}
static PFN_vkVoidFunction deviceproc(VkDevice d,const char*name){return intercept(name,nextdp(d,name));}
static PFN_vkVoidFunction instanceproc(VkInstance i,const char*name){if(i){inst=i;nextdp=(PFN_vkGetDeviceProcAddr)nextip(i,"vkGetDeviceProcAddr");}return intercept(name,nextip(i,name));}
void install_narrow(hwvulkan_device_t*h){nextip=h->GetInstanceProcAddr;h->GetInstanceProcAddr=instanceproc;}
