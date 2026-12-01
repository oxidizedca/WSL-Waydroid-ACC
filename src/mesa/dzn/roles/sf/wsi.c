#define DZN_SF_RENDERENGINE 1
/* Bridge Android native-buffer acquire and release to DZN submissions on the process's
 * Vulkan device. */
#include <hardware/hwvulkan.h>
#include <vulkan/vk_android_native_buffer.h>
#include <android/hardware_buffer.h>
#include <android/log.h>
#include <poll.h>
#include <pthread.h>
#include <errno.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#define S(x) .sType=VK_STRUCTURE_TYPE_##x
#define LOG(...) __android_log_print(4,"DZNWSI",__VA_ARGS__)
static PFN_vkGetInstanceProcAddr ip;static PFN_vkGetDeviceProcAddr dp;static VkInstance inst;static VkDevice dev;
/* Android supplies a fence or semaphore on acquire. Signal it on the reserved queue
 * under the submit lock. */
static VkQueue app_q[2], acquire_q;
static unsigned app_queue_count;
static pthread_mutex_t acquire_submit=PTHREAD_MUTEX_INITIALIZER;
static pthread_mutex_t slot_table=PTHREAD_MUTEX_INITIALIZER;
static int present_queue(VkQueue q) {
 for(unsigned i=0;i<app_queue_count;i++) if(app_q[i]==q)return 1;
 return 0;
}
static VkPhysicalDeviceMemoryProperties props;
#define I(x) ((PFN_vk##x)ip(inst,"vk"#x))
#define D(x) ((PFN_vk##x)dp(dev,"vk"#x))
typedef struct {VkImage im;VkDeviceMemory mem,bmem;VkBuffer buf;VkCommandPool pool;VkCommandBuffer cmd;VkFence fence;AHardwareBuffer *ah;unsigned w,h,ticks;int release_failed;struct share_work *work; int owned,cpu,confirmed,gpu_only,plane; unsigned token,stride; uint64_t key;} Slot;
static Slot slots[16]; static Slot*lookup_locked(VkImage im){for(unsigned i=0;i<16;i++)if(slots[i].im==im)return slots+i;return NULL;}
static Slot *lookup(VkImage im){
 pthread_mutex_lock(&slot_table);Slot *s=lookup_locked(im);pthread_mutex_unlock(&slot_table);return s;
}
static void share_drop(Slot *s);
static void drop(Slot*s){share_drop(s);if(s->fence)D(DestroyFence)(dev,s->fence,0);if(s->pool)D(DestroyCommandPool)(dev,s->pool,0);if(s->buf)D(DestroyBuffer)(dev,s->buf,0);if(s->im)D(DestroyImage)(dev,s->im,0);if(s->mem)D(FreeMemory)(dev,s->mem,0);if(s->bmem)D(FreeMemory)(dev,s->bmem,0);if(s->ah)AHardwareBuffer_release(s->ah);memset(s,0,sizeof *s);}
static VkResult allocm(VkMemoryRequirements r,VkMemoryPropertyFlags need,VkDeviceMemory *out){for(unsigned i=0;i<props.memoryTypeCount;i++)if((r.memoryTypeBits&(1u<<i)) && (props.memoryTypes[i].propertyFlags&need)==need){VkMemoryAllocateInfo a={S(MEMORY_ALLOCATE_INFO),.allocationSize=r.size,.memoryTypeIndex=i};return D(AllocateMemory)(dev,&a,0,out);}return VK_ERROR_FEATURE_NOT_PRESENT;}
#include "shared.inc"
static VkResult create(VkDevice d,const VkImageCreateInfo*ci,const VkAllocationCallbacks*al,VkImage*out){
 const VkBaseInStructure*n=ci->pNext;while(n&&n->sType!=VK_STRUCTURE_TYPE_NATIVE_BUFFER_ANDROID)n=n->pNext;
 if(!n)return D(CreateImage)(d,ci,al,out);
 VkNativeBufferANDROID*nb=(void*)n;
 if(!nb->ahb||ci->format!=VK_FORMAT_R8G8B8A8_UNORM||ci->flags||ci->arrayLayers!=1||ci->samples!=1)return VK_ERROR_FORMAT_NOT_SUPPORTED;
 pthread_mutex_lock(&slot_table);Slot*s=NULL;for(unsigned i=0;i<16;i++)if(!slots[i].im){s=slots+i;break;}if(!s){pthread_mutex_unlock(&slot_table);return VK_ERROR_TOO_MANY_OBJECTS;}
 s->ah=nb->ahb;AHardwareBuffer_acquire(s->ah);s->w=ci->extent.width;s->h=ci->extent.height;share_identify(s,nb); VkResult rr;
#define TRY(x) do{rr=(x);if(rr!=VK_SUCCESS){LOG("fail %s=%d",#x,rr);goto failed;}}while(0)
 VkImageCreateInfo c=*ci;c.pNext=NULL;c.usage|=VK_IMAGE_USAGE_TRANSFER_SRC_BIT;TRY(D(CreateImage)(d,&c,0,&s->im));VkMemoryRequirements req;D(GetImageMemoryRequirements)(d,s->im,&req);TRY(allocm(req,0,&s->mem));TRY(D(BindImageMemory)(d,s->im,s->mem,0));
 if(!s->cpu){*out=s->im;pthread_mutex_unlock(&slot_table);return VK_SUCCESS;}
 VkBufferCreateInfo b={S(BUFFER_CREATE_INFO),.size=(VkDeviceSize)s->w*s->h*4,.usage=VK_BUFFER_USAGE_TRANSFER_DST_BIT};TRY(D(CreateBuffer)(d,&b,0,&s->buf));D(GetBufferMemoryRequirements)(d,s->buf,&req);TRY(allocm(req,VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT,&s->bmem));TRY(D(BindBufferMemory)(d,s->buf,s->bmem,0));
 VkCommandPoolCreateInfo pi={S(COMMAND_POOL_CREATE_INFO)};TRY(D(CreateCommandPool)(d,&pi,0,&s->pool));VkCommandBufferAllocateInfo ai={S(COMMAND_BUFFER_ALLOCATE_INFO),.commandPool=s->pool,.commandBufferCount=1};TRY(D(AllocateCommandBuffers)(d,&ai,&s->cmd));VkCommandBufferBeginInfo begin={S(COMMAND_BUFFER_BEGIN_INFO)};TRY(D(BeginCommandBuffer)(s->cmd,&begin));VkImageMemoryBarrier ib={S(IMAGE_MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_MEMORY_WRITE_BIT,.dstAccessMask=VK_ACCESS_TRANSFER_READ_BIT,.oldLayout=VK_IMAGE_LAYOUT_PRESENT_SRC_KHR,.newLayout=VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL,.srcQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.dstQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.image=s->im,.subresourceRange={VK_IMAGE_ASPECT_COLOR_BIT,0,1,0,1}};
 D(CmdPipelineBarrier)(s->cmd,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,0,0,NULL,0,NULL,1,&ib);
 VkBufferImageCopy copy={.imageSubresource={VK_IMAGE_ASPECT_COLOR_BIT,0,0,1},.imageExtent={s->w,s->h,1}};D(CmdCopyImageToBuffer)(s->cmd,s->im,ib.newLayout,s->buf,1,&copy);
 VkBufferMemoryBarrier bb={S(BUFFER_MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT,.dstAccessMask=VK_ACCESS_HOST_READ_BIT,.srcQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.dstQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.buffer=s->buf,.size=VK_WHOLE_SIZE};ib.oldLayout=ib.newLayout;ib.newLayout=VK_IMAGE_LAYOUT_PRESENT_SRC_KHR;ib.srcAccessMask=VK_ACCESS_TRANSFER_READ_BIT;ib.dstAccessMask=0;
 D(CmdPipelineBarrier)(s->cmd,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT|VK_PIPELINE_STAGE_HOST_BIT,0,0,NULL,1,&bb,1,&ib);TRY(D(EndCommandBuffer)(s->cmd));VkFenceCreateInfo fc={S(FENCE_CREATE_INFO)};TRY(D(CreateFence)(d,&fc,NULL,&s->fence));*out=s->im;pthread_mutex_unlock(&slot_table);return VK_SUCCESS;
failed:drop(s);pthread_mutex_unlock(&slot_table);return rr;}
static void destroy(VkDevice d,VkImage im,const VkAllocationCallbacks*a){pthread_mutex_lock(&slot_table);Slot*s=lookup_locked(im);if(!im||!s){pthread_mutex_unlock(&slot_table);D(DestroyImage)(d,im,a);return;}drop(s);pthread_mutex_unlock(&slot_table);}
static VkResult usage(VkDevice d,VkFormat f,VkImageUsageFlags u,int*out){if(f!=VK_FORMAT_R8G8B8A8_UNORM)return VK_ERROR_FORMAT_NOT_SUPPORTED;*out=(atomic_load(&force_legacy)?AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN:AHARDWAREBUFFER_USAGE_GPU_COLOR_OUTPUT)|AHARDWAREBUFFER_USAGE_GPU_SAMPLED_IMAGE;return VK_SUCCESS;}
static VkResult acquire(VkDevice d,VkImage im,int fd,VkSemaphore sem,VkFence fence){Slot*s=lookup(im);if(fd>=0){struct pollfd p={fd,POLLIN,0};int v;do v=poll(&p,1,5000);while(v<0&&errno==EINTR);close(fd);if(v<=0||!(p.revents&POLLIN)||(p.revents&(POLLERR|POLLNVAL)))return VK_ERROR_DEVICE_LOST;}
 if(s&&s->release_failed)return VK_ERROR_DEVICE_LOST;
 if(!s||s->owned)return VK_ERROR_INITIALIZATION_FAILED;
 VkSubmitInfo su={S(SUBMIT_INFO),.signalSemaphoreCount=!!sem,.pSignalSemaphores=&sem};pthread_mutex_lock(&acquire_submit);VkResult rr=D(QueueSubmit)(acquire_q,1,&su,fence);pthread_mutex_unlock(&acquire_submit);if(!rr){s->owned=1;}return rr;}
static VkResult releaseim(VkQueue q,uint32_t nw,const VkSemaphore*ws,VkImage im,int*out){*out=-1;Slot*s=lookup(im);if(!present_queue(q)||!s||!s->owned||nw>16)return VK_ERROR_INITIALIZATION_FAILED;VkPipelineStageFlags stages[16];for(unsigned i=0;i<nw;i++)stages[i]=VK_PIPELINE_STAGE_ALL_COMMANDS_BIT;
 if(s->release_failed)return VK_ERROR_DEVICE_LOST;
 VkSubmitInfo su={S(SUBMIT_INFO),.waitSemaphoreCount=nw,.pWaitSemaphores=ws,.pWaitDstStageMask=stages,.commandBufferCount=1,.pCommandBuffers=&s->cmd};VkResult rr;
 if(!atomic_load(&force_legacy)){
 int consumed=0,uncertain=0;VkResult sh=shared_frame(s,q,su,&consumed,&uncertain);
 if(!sh)return sh;
 LOG("shared miss rc=%d consumed=%d uncertain=%d cpu=%d key=%llu",sh,consumed,uncertain,s->cpu,(unsigned long long)s->key);
 atomic_store(&force_legacy,1);
 if(uncertain || sh==VK_ERROR_DEVICE_LOST)s->release_failed=1;
 if(sh==VK_ERROR_DEVICE_LOST)return sh;
 if(uncertain || !s->cpu)return VK_ERROR_OUT_OF_DATE_KHR;
 if(consumed){su.waitSemaphoreCount=0;su.pWaitSemaphores=NULL;su.pWaitDstStageMask=NULL;}
 }else if(!s->cpu)return VK_ERROR_OUT_OF_DATE_KHR;
 TRY(D(ResetFences)(dev,1,&s->fence));TRY(D(QueueSubmit)(q,1,&su,s->fence));TRY(D(WaitForFences)(dev,1,&s->fence,VK_TRUE,5000000000ull));void*src,*dst;TRY(D(MapMemory)(dev,s->bmem,0,VK_WHOLE_SIZE,0,&src)); VkMappedMemoryRange mr={S(MAPPED_MEMORY_RANGE),.memory=s->bmem,.size=VK_WHOLE_SIZE};rr=D(InvalidateMappedMemoryRanges)(dev,1,&mr);
 if(!rr){AHardwareBuffer_Desc desc;AHardwareBuffer_describe(s->ah,&desc);int u=-1;if(desc.width==s->w&&desc.height==s->h&&desc.stride>=s->w&&desc.format==AHARDWAREBUFFER_FORMAT_R8G8B8A8_UNORM)u=AHardwareBuffer_lock(s->ah,AHARDWAREBUFFER_USAGE_CPU_WRITE_OFTEN,-1,NULL,&dst);
 if(u){LOG("AHB lock rc=%d format=%u stride=%u usage=%llx",u,desc.format,desc.stride,(unsigned long long)desc.usage);rr=VK_ERROR_MEMORY_MAP_FAILED;}else{
   for(unsigned y=0;y<s->h;y++)memcpy((char*)dst+(size_t)y*desc.stride*4,(char*)src+(size_t)y*s->w*4,(size_t)s->w*4);
   /* Finish the linear plane's CPU write before Android queues it. A null fence
    * argument waits for unlock. */
   if(AHardwareBuffer_unlock(s->ah,NULL))rr=VK_ERROR_DEVICE_LOST;
   else{s->ticks++;s->owned=0;}
 }}D(UnmapMemory)(dev,s->bmem);
failed:
 /* The copy may still own the slot's fence and command buffer after a timeout. Mark the
  * release unresolved. */
 if(rr!=VK_SUCCESS){s->release_failed=1;return rr<0?rr:VK_ERROR_DEVICE_LOST;}
 return VK_SUCCESS;}
#include "settings-ahb.inc"
static VkResult enumerate(VkPhysicalDevice p,const char*layer,uint32_t*n,VkExtensionProperties*out){if(layer)return I(EnumerateDeviceExtensionProperties)(p,layer,n,out);unsigned cap=out?*n:0;VkResult r=I(EnumerateDeviceExtensionProperties)(p,NULL,n,out);if(r||!out){if(!out&&!r)(*n)+=2;return r;}if(*n==cap)return VK_INCOMPLETE;out[(*n)++]=(VkExtensionProperties){VK_ANDROID_NATIVE_BUFFER_EXTENSION_NAME,5};if(*n==cap)return VK_INCOMPLETE;out[(*n)++]=(VkExtensionProperties){AHBEXT,2};return VK_SUCCESS;}
static pthread_mutex_t lifecycle=PTHREAD_MUTEX_INITIALIZER;
/* Reserve a queue in family zero for native acquire and expose the remaining supported
 * queues to clients. */
static uint32_t public_queues(uint32_t n){return n>2?2:n>0?n-1:0;}
static void wsi_families(VkPhysicalDevice p,uint32_t*n,VkQueueFamilyProperties*out){
 uint32_t cap=out&&*n?1:0;
 if(out&&!cap){*n=0;return;}
 VkQueueFamilyProperties first;uint32_t one=1;
 I(GetPhysicalDeviceQueueFamilyProperties)(p,&one,&first);
 *n=one&&public_queues(first.queueCount)?1:0;
 if(out&&*n){*out=first;out->queueCount=public_queues(out->queueCount);}
}
static void wsi_families2(VkPhysicalDevice p,uint32_t*n,VkQueueFamilyProperties2*out){
 if(!out){wsi_families(p,n,NULL);return;}
 if(!*n)return;
 *n=1;I(GetPhysicalDeviceQueueFamilyProperties2)(p,n,out);
 if(*n){out->queueFamilyProperties.queueCount=public_queues(out->queueFamilyProperties.queueCount);if(!out->queueFamilyProperties.queueCount)*n=0;}
}
static VkResult device_locked(VkPhysicalDevice p,const VkDeviceCreateInfo*ci,const VkAllocationCallbacks*al,VkDevice*out){
 if(dev||ci->queueCreateInfoCount!=1)return VK_ERROR_FEATURE_NOT_PRESENT;
 VkDeviceQueueCreateInfo qi=ci->pQueueCreateInfos[0];
 const uint32_t count=qi.queueCount;
 if(qi.flags || qi.queueFamilyIndex!=0 || !count || count>2)return VK_ERROR_FEATURE_NOT_PRESENT;
 VkQueueFamilyProperties family;uint32_t nf=1;
 I(GetPhysicalDeviceQueueFamilyProperties)(p,&nf,&family);
 if(!nf || family.queueCount<=count || !(family.queueFlags&VK_QUEUE_GRAPHICS_BIT))return VK_ERROR_FEATURE_NOT_PRESENT;
 float priorities[3];memcpy(priorities,qi.pQueuePriorities,count*sizeof(float));
 priorities[count]=qi.pQueuePriorities[0];qi.pQueuePriorities=priorities;qi.queueCount=count+1;
 const char*ex[129];if(ci->enabledExtensionCount>128)return VK_ERROR_EXTENSION_NOT_PRESENT;VkDeviceCreateInfo c=*ci;c.pQueueCreateInfos=&qi;c.ppEnabledExtensionNames=ex;c.enabledExtensionCount=0;for(unsigned i=0;i<ci->enabledExtensionCount;i++)if(strcmp(ci->ppEnabledExtensionNames[i],VK_ANDROID_NATIVE_BUFFER_EXTENSION_NAME)&&strcmp(ci->ppEnabledExtensionNames[i],AHBEXT))ex[c.enabledExtensionCount++]=ci->ppEnabledExtensionNames[i];
 int have=0;for(unsigned z=0;z<c.enabledExtensionCount;z++)have|=!strcmp(ex[z],VK_KHR_EXTERNAL_MEMORY_FD_EXTENSION_NAME);
 if(!have)ex[c.enabledExtensionCount++]=VK_KHR_EXTERNAL_MEMORY_FD_EXTENSION_NAME;
 VkResult rr=I(CreateDevice)(p,&c,al,out);if(rr==VK_ERROR_EXTENSION_NOT_PRESENT && !have){c.enabledExtensionCount--;atomic_store(&force_legacy,1);rr=I(CreateDevice)(p,&c,al,out);}if(!rr){dev=*out;aph=p;__atomic_store_n(&mirror_failed,0,__ATOMIC_RELEASE);I(GetPhysicalDeviceMemoryProperties)(p,&props);app_queue_count=count;
 for(unsigned j=0;j<count;j++)D(GetDeviceQueue)(dev,0,j,&app_q[j]);
 D(GetDeviceQueue)(dev,0,count,&acquire_q);
 }return rr;}
static VkResult device(VkPhysicalDevice p,const VkDeviceCreateInfo*c,const VkAllocationCallbacks*a,VkDevice*out){
 pthread_mutex_lock(&lifecycle);VkResult r=device_locked(p,c,a,out);pthread_mutex_unlock(&lifecycle);return r;
}
static void enddev(VkDevice d,const VkAllocationCallbacks*a){
 pthread_mutex_lock(&lifecycle);sf_stop();sf_upload_stop();sf_up_drain();((PFN_vkDestroyDevice)dp(d,"vkDestroyDevice"))(d,a);
 if(dev==d){dev=VK_NULL_HANDLE;acquire_q=VK_NULL_HANDLE;app_queue_count=0;memset(app_q,0,sizeof app_q);}
 pthread_mutex_unlock(&lifecycle);
}
#define SEL(n,f) if(!strcmp(name,"vk"#n))return (PFN_vkVoidFunction)f
static PFN_vkVoidFunction gdp(VkDevice d,const char*name){SEL(GetDeviceProcAddr,gdp);PFN_vkVoidFunction ah=ah_entry(name);if(ah)return ah;SEL(DestroyDevice,enddev);SEL(CreateImage,create);SEL(DestroyImage,destroy);SEL(GetSwapchainGrallocUsageANDROID,usage);SEL(AcquireImageANDROID,acquire);SEL(QueueSignalReleaseImageANDROID,releaseim);return dp(d,name);}
static PFN_vkVoidFunction gip(VkInstance i,const char*name){if(i){PFN_vkVoidFunction ah=ah_entry(name);if(ah)return ah;inst=i;dp=(PFN_vkGetDeviceProcAddr)ip(i,"vkGetDeviceProcAddr");SEL(GetPhysicalDeviceQueueFamilyProperties,wsi_families);SEL(GetPhysicalDeviceQueueFamilyProperties2,wsi_families2);SEL(GetPhysicalDeviceQueueFamilyProperties2KHR,wsi_families2);SEL(GetDeviceProcAddr,gdp);SEL(EnumerateDeviceExtensionProperties,enumerate);SEL(CreateDevice,device);SEL(DestroyDevice,enddev);}return ip(i,name);}
void wsi_setup(hwvulkan_device_t *h)
{
    ip = h->GetInstanceProcAddr;
    h->GetInstanceProcAddr = gip;
}
