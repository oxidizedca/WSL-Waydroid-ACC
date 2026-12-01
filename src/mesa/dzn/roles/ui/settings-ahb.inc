/* Ganesh imports dedicated RGBA8 hardware buffers. External queue-family ownership
 * transitions in primary command buffers mark the transfer points. */
#include <vulkan/vulkan_android.h>
#define AHBEXT VK_ANDROID_EXTERNAL_MEMORY_ANDROID_HARDWARE_BUFFER_EXTENSION_NAME
#define HBIT VK_EXTERNAL_MEMORY_HANDLE_TYPE_ANDROID_HARDWARE_BUFFER_BIT_ANDROID
#define BAD VK_ERROR_INVALID_EXTERNAL_HANDLE
#include "sf-plane.inc"
#include <sys/system_properties.h>
/* When SurfaceFlinger uses GLES, select the snapshot path by package. */
static int legacy_settings_snapshot(void){
 char name[96]={0};int fd=open("/proc/self/cmdline",O_RDONLY|O_CLOEXEC);
 if(fd<0)return 0;ssize_t n=read(fd,name,sizeof(name)-1);close(fd);
 return n>0&&!strcmp(name,"com.android.settings");}
/* The Vulkan compositor consumes the synchronized linear plane directly. */
static int sf_reads_linear_planes(void){
 char backend[PROP_VALUE_MAX]={0};
 return __system_property_get("debug.renderengine.backend",backend)>0 &&
        (!strcmp(backend,"skiavkthreaded")||!strcmp(backend,"skiavk"));}
static int linear_color_target(const VkPhysicalDeviceImageFormatInfo2*i){
 /* Report CPU access for eligible external color targets according to the queried
  * format and usage. */
 return (i->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT) &&
        (i->format==VK_FORMAT_R8G8B8A8_UNORM||i->format==VK_FORMAT_B8G8R8A8_UNORM) &&
        sf_reads_linear_planes();}
static VkPhysicalDevice aph;
static pthread_mutex_t ah_lock=PTHREAD_MUTEX_INITIALIZER;
#define LOCK pthread_mutex_lock(&ah_lock)
#define UNLOCK pthread_mutex_unlock(&ah_lock)
typedef struct { VkBuffer b; VkDeviceMemory m; void *ptr;} Staging;
typedef struct AImageRec {
#ifdef DZN_HWUI_SHARED
 Slot snapshot; /* borrows this import's image and AHB */
#endif
 VkDeviceSize cache_size;int bitmap;SfPlane plane;VkFormat fmt;VkImage im; VkDeviceMemory mem; AHardwareBuffer *ah; uint32_t w,h; VkImageUsageFlags usage; Staging up,down; struct AImageRec *next;} AImageRec;
static AImageRec *aims;
static AImageRec *ah_find(VkImage im){for(AImageRec*x=aims;x;x=x->next)if(x->im==im)return x;return 0;}
static const void *ah_chain(const void *p,VkStructureType t){for(const VkBaseInStructure*b=p;b;b=b->pNext)if(b->sType==t)return b;return 0;}
static const VkImageUsageFlags autypes=VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT|VK_IMAGE_USAGE_SAMPLED_BIT|VK_IMAGE_USAGE_TRANSFER_SRC_BIT|VK_IMAGE_USAGE_TRANSFER_DST_BIT;
static VkImageCreateInfo ah_ci(unsigned w,unsigned h,VkImageUsageFlags u){return (VkImageCreateInfo){S(IMAGE_CREATE_INFO),.imageType=VK_IMAGE_TYPE_2D,.format=VK_FORMAT_R8G8B8A8_UNORM,.extent={w,h,1},.mipLevels=1,.arrayLayers=1,.samples=1,.tiling=VK_IMAGE_TILING_OPTIMAL,.usage=u|3,.sharingMode=VK_SHARING_MODE_EXCLUSIVE};}
static VkResult ah_query(VkPhysicalDevice p,const VkPhysicalDeviceImageFormatInfo2*i,VkImageFormatProperties2*o){
 const VkPhysicalDeviceExternalImageFormatInfo *ex=ah_chain(i->pNext,VK_STRUCTURE_TYPE_PHYSICAL_DEVICE_EXTERNAL_IMAGE_FORMAT_INFO);
 if(!ex||ex->handleType!=HBIT)return I(GetPhysicalDeviceImageFormatProperties2)(p,i,o);
 if(i->pNext!=ex||ex->pNext||(i->format!=VK_FORMAT_R8G8B8A8_UNORM&&i->format!=VK_FORMAT_R16G16B16A16_SFLOAT&&i->format!=VK_FORMAT_B8G8R8A8_UNORM)||i->type!=VK_IMAGE_TYPE_2D||i->tiling||i->flags||!i->usage||(i->usage&~autypes)) return VK_ERROR_FORMAT_NOT_SUPPORTED;
 if(i->format==VK_FORMAT_R16G16B16A16_SFLOAT&&(i->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT)){
 AHardwareBuffer_Desc test={.width=384,.height=384,.layers=1,.format=AHARDWAREBUFFER_FORMAT_R16G16B16A16_FLOAT,.usage=AHARDWAREBUFFER_USAGE_GPU_COLOR_OUTPUT|AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE};
 if(!AHardwareBuffer_isSupported(&test))return VK_ERROR_FORMAT_NOT_SUPPORTED;}
 VkPhysicalDeviceImageFormatInfo2 v=*i;v.pNext=0;VkImageFormatProperties2 result={S(IMAGE_FORMAT_PROPERTIES_2)};
 VkResult r=I(GetPhysicalDeviceImageFormatProperties2)(p,&v,&result);if(r)return r;
 o->imageFormatProperties=result.imageFormatProperties;o->imageFormatProperties.maxMipLevels=o->imageFormatProperties.maxArrayLayers=o->imageFormatProperties.sampleCounts=1;
 for(VkBaseOutStructure*b=o->pNext;b;b=b->pNext){
 if(b->sType==VK_STRUCTURE_TYPE_ANDROID_HARDWARE_BUFFER_USAGE_ANDROID)((VkAndroidHardwareBufferUsageANDROID*)b)->androidHardwareBufferUsage=AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE|AHARDWAREBUFFER_USAGE_GPU_COLOR_OUTPUT
#ifdef DZN_HWUI_SHARED
 |(linear_color_target(i)?(AHARDWAREBUFFER_USAGE_CPU_READ_OFTEN|AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN):0)
#else
 |AHARDWAREBUFFER_USAGE_CPU_READ_OFTEN|AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN
#endif
 ;
 else if(b->sType==VK_STRUCTURE_TYPE_EXTERNAL_IMAGE_FORMAT_PROPERTIES)((VkExternalImageFormatProperties*)b)->externalMemoryProperties=(VkExternalMemoryProperties){VK_EXTERNAL_MEMORY_FEATURE_DEDICATED_ONLY_BIT|VK_EXTERNAL_MEMORY_FEATURE_IMPORTABLE_BIT,0,HBIT};
 else return VK_ERROR_FORMAT_NOT_SUPPORTED;}return VK_SUCCESS;
}
static VkResult ah_properties(VkDevice d,const AHardwareBuffer*a,VkAndroidHardwareBufferPropertiesANDROID*o){
 AHardwareBuffer_Desc desc;AHardwareBuffer_describe(a,&desc);
 const SfFormat*fmt=sf_format(desc.format);if(!fmt||desc.layers!=1||(desc.usage&AHARDWAREBUFFER_USAGE_PROTECTED_CONTENT))return BAD;
 VkImage temp; VkImageCreateInfo c=ah_ci(desc.width,desc.height,autypes);c.format=fmt->vk;VkResult r=D(CreateImage)(d,&c,0,&temp);if(r)return r;
 VkMemoryRequirements req;D(GetImageMemoryRequirements)(d,temp,&req);D(DestroyImage)(d,temp,0);
 o->allocationSize=req.size;o->memoryTypeBits=req.memoryTypeBits;
 VkFormatProperties f;I(GetPhysicalDeviceFormatProperties)(aph,c.format,&f);
 for(VkBaseOutStructure*b=o->pNext;b;b=b->pNext){
 if(b->sType==VK_STRUCTURE_TYPE_ANDROID_HARDWARE_BUFFER_FORMAT_PROPERTIES_ANDROID){
 VkAndroidHardwareBufferFormatPropertiesANDROID*v=(void*)b;*v=(VkAndroidHardwareBufferFormatPropertiesANDROID){.sType=b->sType,.pNext=b->pNext,.format=c.format,.externalFormat=desc.format==5?UINT64_C(0x5346424700000005):0,.formatFeatures=f.optimalTilingFeatures};}
 else return BAD;}return VK_SUCCESS;
}
static VkResult ah_create(VkDevice d,const VkImageCreateInfo*c,const VkAllocationCallbacks*a,VkImage*out){
 const VkExternalMemoryImageCreateInfo *ex=ah_chain(c->pNext,VK_STRUCTURE_TYPE_EXTERNAL_MEMORY_IMAGE_CREATE_INFO);
 if(!ex||!(ex->handleTypes&HBIT))return create(d,c,a,out);
 VkImageCreateInfo normalized;
 const VkExternalFormatANDROID*alias=ah_chain(ex->pNext,VK_STRUCTURE_TYPE_EXTERNAL_FORMAT_ANDROID);
 int bg=alias&&alias->externalFormat==UINT64_C(0x5346424700000005)&&c->format==VK_FORMAT_UNDEFINED;
 if(bg){if(c->usage!=VK_IMAGE_USAGE_SAMPLED_BIT)return VK_ERROR_FORMAT_NOT_SUPPORTED;normalized=*c;normalized.format=VK_FORMAT_B8G8R8A8_UNORM;c=&normalized;}
 if(ex->handleTypes!=HBIT||(c->format!=VK_FORMAT_R8G8B8A8_UNORM&&c->format!=VK_FORMAT_R16G16B16A16_SFLOAT&&c->format!=VK_FORMAT_B8G8R8A8_UNORM)||c->extent.depth!=1||c->flags||c->samples!=1||c->mipLevels!=1||c->arrayLayers!=1||c->imageType!=VK_IMAGE_TYPE_2D||c->tiling||c->usage&~autypes||c->pNext!=ex)return VK_ERROR_FORMAT_NOT_SUPPORTED;
 if(ex->pNext){const VkExternalFormatANDROID*f=ex->pNext;if(f->sType!=VK_STRUCTURE_TYPE_EXTERNAL_FORMAT_ANDROID||(f->externalFormat&&!bg)||f->pNext)return BAD;}
 AImageRec*x=calloc(1,sizeof *x);if(!x)return VK_ERROR_OUT_OF_HOST_MEMORY;
 VkImageCreateInfo ci=*c;ci.pNext=0;ci.usage|=3;VkResult r=D(CreateImage)(d,&ci,a,out);if(r){free(x);return r;}
 x->fmt=c->format;x->im=*out;x->w=c->extent.width;x->h=c->extent.height;x->usage=ci.usage;LOCK;x->next=aims;aims=x;UNLOCK;return VK_SUCCESS;
}
static void st_drop(Staging*s){if(s->ptr)D(UnmapMemory)(dev,s->m);if(s->b)D(DestroyBuffer)(dev,s->b,0);if(s->m)D(FreeMemory)(dev,s->m,0);*s=(Staging){0};}
static VkResult st_make(Staging*s,VkDeviceSize z,VkBufferUsageFlags u){
 VkBufferCreateInfo b={S(BUFFER_CREATE_INFO),.size=z,.usage=u};VkResult r=D(CreateBuffer)(dev,&b,0,&s->b);if(r)return r;
 VkMemoryRequirements req;D(GetBufferMemoryRequirements)(dev,s->b,&req);
 VkMemoryPropertyFlags flags=VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT|VK_MEMORY_PROPERTY_HOST_COHERENT_BIT;
 /* DZN's first coherent type can be WRITE_COMBINE. It suits uploads but
  * makes CPU reads of a full CLIENT target very expensive on a discrete GPU. */
 if(u==VK_BUFFER_USAGE_TRANSFER_DST_BIT){
  VkMemoryPropertyFlags rd=flags|VK_MEMORY_PROPERTY_HOST_CACHED_BIT;
  for(unsigned i=0;i<props.memoryTypeCount;i++)if((req.memoryTypeBits&(1u<<i)) &&
      (props.memoryTypes[i].propertyFlags&rd)==rd){flags=rd;break;}
 }
 if((r=allocm(req,flags,&s->m))||(r=D(BindBufferMemory)(dev,s->b,s->m,0)))return r;
 return D(MapMemory)(dev,s->m,0,VK_WHOLE_SIZE,0,&s->ptr);
}
#include "app-pool.inc"
static VkResult ah_alloc(VkDevice d,const VkMemoryAllocateInfo*i,const VkAllocationCallbacks*a,VkDeviceMemory*out){
 const VkImportAndroidHardwareBufferInfoANDROID*in=ah_chain(i->pNext,VK_STRUCTURE_TYPE_IMPORT_ANDROID_HARDWARE_BUFFER_INFO_ANDROID);
 if(!in)return D(AllocateMemory)(d,i,a,out);
 const VkMemoryDedicatedAllocateInfo*ded=ah_chain(i->pNext,VK_STRUCTURE_TYPE_MEMORY_DEDICATED_ALLOCATE_INFO);
 if(!ded||!ded->image||!in->buffer)return BAD;LOCK;AImageRec*x=ah_find(ded->image);UNLOCK;if(!x||x->ah)return BAD;
 AHardwareBuffer_Desc desc;AHardwareBuffer_describe(in->buffer,&desc);if(desc.width!=x->w||desc.height!=x->h||desc.layers!=1||(!sf_format(desc.format)||sf_format(desc.format)->vk!=x->fmt)||desc.usage&AHARDWAREBUFFER_USAGE_PROTECTED_CONTENT)return BAD;
 VkMemoryRequirements req;D(GetImageMemoryRequirements)(d,x->im,&req);if(i->memoryTypeIndex>=32||!(req.memoryTypeBits&(1u<<i->memoryTypeIndex)))return BAD;
 VkMemoryDedicatedAllocateInfo k=*ded;k.pNext=0;VkMemoryAllocateInfo m=*i;m.pNext=&k;m.allocationSize=req.size;
 SfPlane plane={0};VkDeviceSize size=(VkDeviceSize)x->w*x->h*sf_format(desc.format)->bytes;VkResult r;
 int stage=1;x->bitmap=desc.usage==AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE;if(!sf_plane(&plane,in->buffer,x->bitmap||!!(x->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT))){LOG("SF plane reject %ux%u format=%u usage=%llx",x->w,x->h,desc.format,(unsigned long long)desc.usage);return BAD;}
#ifdef DZN_HWUI_SHARED
 /* HWUI owns this window target's writes; the compositor samples the published result. */
 if(desc.usage==0xb00 && !sf_reads_linear_planes() && legacy_settings_snapshot() && desc.format==1 && accepts_shape(SETTINGS,x->w,x->h) &&
    (x->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT)){
    Slot *s=&x->snapshot;s->im=x->im;s->ah=in->buffer;s->w=x->w;s->h=x->h;
    VkNativeBufferANDROID nb={0};share_identify(s,&nb);
    if(!s->key||!s->gpu_only){munmap(plane.map,plane.len);return BAD;}
    stage=0;
 }
#endif
 x->cache_size=(stage&&desc.usage==0xb33&&(desc.format==1||desc.format==5)&&(x->usage&VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT))?size:0;
 if((stage && (r=ac_get(&x->up,size,VK_BUFFER_USAGE_TRANSFER_SRC_BIT,x->cache_size!=0)))||(stage && (r=ac_get(&x->down,size,VK_BUFFER_USAGE_TRANSFER_DST_BIT,x->cache_size!=0)))||(r=D(AllocateMemory)(d,&m,a,out))){munmap(plane.map,plane.len);st_drop(&x->up);st_drop(&x->down);return r;}
 AHardwareBuffer_acquire(in->buffer);LOCK;x->plane=plane;x->ah=in->buffer;x->mem=*out;UNLOCK;return VK_SUCCESS;
}
static VkResult ah_get(VkDevice d,const VkMemoryGetAndroidHardwareBufferInfoANDROID*i,AHardwareBuffer**out){LOCK;for(AImageRec*x=aims;x;x=x->next)if(x->ah&&x->mem==i->memory){*out=x->ah;AHardwareBuffer_acquire(*out);UNLOCK;return VK_SUCCESS;}UNLOCK;return BAD;}
static void ah_destroy(VkDevice d,VkImage im,const VkAllocationCallbacks*a){
 LOCK;AImageRec**pp=&aims;while(*pp&&(*pp)->im!=im)pp=&(*pp)->next;AImageRec*x=*pp;if(x)*pp=x->next;UNLOCK;
 if(!x){destroy(d,im,a);return;}
#ifdef DZN_HWUI_SHARED
 if(x->snapshot.key){share_drop(&x->snapshot);}
#endif
 if(x->plane.map)munmap(x->plane.map,x->plane.len);ac_put(&x->up,x->cache_size,VK_BUFFER_USAGE_TRANSFER_SRC_BIT);ac_put(&x->down,x->cache_size,VK_BUFFER_USAGE_TRANSFER_DST_BIT);if(x->ah)AHardwareBuffer_release(x->ah);D(DestroyImage)(d,im,a);free(x);
}

#include "bgra.inc"
#include "transfers.inc"
