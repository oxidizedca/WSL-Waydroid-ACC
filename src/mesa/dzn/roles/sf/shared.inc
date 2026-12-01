/* Publish a snapshot with its own lifetime. The broker and compositor can retain that
 * generation after the producer reacquires its Vulkan slot. */
#include "wire.h"
#include <cutils/native_handle.h>
#include <dlfcn.h>
#include <sys/eventfd.h>
#include <stdatomic.h>
static atomic_int force_legacy;
static atomic_uint serial_no;
static void share_identify(Slot *s, const VkNativeBufferANDROID *nb)
{
    const native_handle_t *(*gethandle)(const AHardwareBuffer*)=dlsym(RTLD_DEFAULT,"AHardwareBuffer_getNativeHandle");
    const native_handle_t *h=gethandle?gethandle(s->ah):nb->handle;
    AHardwareBuffer_Desc desc; AHardwareBuffer_describe(s->ah,&desc);
    s->cpu=(desc.usage & AHARDWAREBUFFER_USAGE_CPU_WRITE_MASK)!=0;
    if (!h || h->numFds<1 || desc.layers!=1 || desc.format!=1 || desc.width!=s->w ||
        desc.height!=s->h || !input_layout(s->w,s->h,desc.stride) ||
        (desc.usage & AHARDWAREBUFFER_USAGE_PROTECTED_CONTENT)) return;
    void *lib=dlopen("libnativewindow.so",RTLD_NOW);
    if(!lib)lib=dlopen("libui.so",RTLD_NOW);
    if(!lib)return;
    void **mapper=dlsym(lib,"_ZN7android9SingletonINS_19GraphicBufferMapperEE9sInstanceE");
    int (*id)(void*,const void*,uint64_t*)=dlsym(lib,"_ZN7android19GraphicBufferMapper11getBufferIdEPK13native_handlePm");
    int (*mod)(void*,const void*,uint64_t*)=dlsym(lib,"_ZN7android19GraphicBufferMapper22getPixelFormatModifierEPK13native_handlePm");
    int (*fmt)(void*,const void*,uint32_t*)=dlsym(lib,"_ZN7android19GraphicBufferMapper20getPixelFormatFourCCEPK13native_handlePj");
    uint64_t key=0,m=~0ull;uint32_t f=0;
    if(mapper && *mapper && id && mod && fmt && !id(*mapper,h,&key) && key &&
       !mod(*mapper,h,&m) && !m && !fmt(*mapper,h,&f) && f==0x34324241u){
        s->key=key;s->plane=h->data[0]; /* borrowed from retained AHB */
        s->stride=desc.stride;s->gpu_only=desc.usage==0xb00;s->token=arc4random_uniform(0x3fffffff)+1;
    }
    dlclose(lib);
}
#define SHARE_PROCS(X) X(GetMemoryFdKHR) \
    X(CreateImage) \
    X(GetImageMemoryRequirements) \
    X(AllocateMemory) \
    X(BindImageMemory) \
    X(BeginCommandBuffer) \
    X(CmdPipelineBarrier) \
    X(CmdCopyImage) \
    X(CmdBlitImage) \
    X(EndCommandBuffer) \
    X(QueueSubmit) \
    X(WaitForFences) \
    X(DestroyImage) \
    X(FreeMemory) \
    X(ResetCommandPool) \
    X(ResetFences)

struct share_work {
#define DECL(name) PFN_vk##name name;
    SHARE_PROCS(DECL)
#undef DECL
    VkCommandPool pool;
    VkCommandBuffer cmd;
    VkFence fence;
    /* Only set after a failed wait on an already submitted copy. */
    VkImage held_image;
    VkDeviceMemory held_mem;
    int ready;
};
static void share_drop(Slot *s)
{
    struct share_work *w=s->work;
    if(!w)return;
    if(w->pool)D(DestroyCommandPool)(dev,w->pool,NULL);
    /* Keep the resources from an unresolved submission until the caller destroys the
     * idle swapchain image. */
    if(w->held_image)w->DestroyImage(dev,w->held_image,NULL);
    if(w->held_mem)w->FreeMemory(dev,w->held_mem,NULL);
    if(w->fence)D(DestroyFence)(dev,w->fence,NULL);
    if(w->ready>=0)close(w->ready);
    free(w);s->work=NULL;
}
/* A successful present completes the copy. Reset the producer's work objects while the
 * exported image remains available to consumers. */
static VkResult share_prepare(Slot *s)
{
    struct share_work *w=s->work;
    VkResult r;
    if(w){
        r=w->ResetCommandPool(dev,w->pool,0);
        if(r!=VK_SUCCESS)return r;
        r=w->ResetFences(dev,1,&w->fence);
        return r;
    }
    w=calloc(1,sizeof *w);
    if(!w)return VK_ERROR_OUT_OF_HOST_MEMORY;
    s->work=w;w->ready=-1;
#define LOAD(name) if(!(w->name=D(name))){r=VK_ERROR_FEATURE_NOT_PRESENT;goto fail;}
    SHARE_PROCS(LOAD)
#undef LOAD
    VkCommandPoolCreateInfo pci={S(COMMAND_POOL_CREATE_INFO),.flags=VK_COMMAND_POOL_CREATE_TRANSIENT_BIT,.queueFamilyIndex=0};
    if((r=D(CreateCommandPool)(dev,&pci,NULL,&w->pool))!=VK_SUCCESS)goto fail;
    VkCommandBufferAllocateInfo ca={S(COMMAND_BUFFER_ALLOCATE_INFO),.commandPool=w->pool,.commandBufferCount=1};
    if((r=D(AllocateCommandBuffers)(dev,&ca,&w->cmd))!=VK_SUCCESS)goto fail;
    VkFenceCreateInfo fc={S(FENCE_CREATE_INFO)};
    if((r=D(CreateFence)(dev,&fc,NULL,&w->fence))!=VK_SUCCESS)goto fail;
    /* The broker observes readiness with poll and closes its eventfd duplicate. */
    w->ready=eventfd(1,EFD_CLOEXEC|EFD_NONBLOCK);
    if(w->ready<0){r=VK_ERROR_INITIALIZATION_FAILED;goto fail;}
    return VK_SUCCESS;
fail:
    share_drop(s);return r;
}
#undef SHARE_PROCS
/* consumed records that the submitted copy already waited on the application's
 * semaphores. */
#ifdef DZN_SF_RENDERENGINE
#include "physical.inc"
#endif
static VkResult share_snapshot(Slot *s,VkQueue q,VkSubmitInfo sub,int *consumed,int *uncertain,
                               VkImageLayout source_layout,int system_window)
{
    VkResult r=VK_ERROR_INITIALIZATION_FAILED;
    VkImage im=0;VkDeviceMemory mem=0;struct share_work *w=NULL;
    int fd=-1,sd=-1, fused=s->confirmed && s->gpu_only;

    if(!s->key)return r;
#define SH(x) do{r=(x);if(r!=VK_SUCCESS){LOG("shared: %s -> %d",#x,r);goto done;}}while(0)
    int reused=0;
#ifdef DZN_SF_RENDERENGINE
    if(system_window==2)reused=sf_take(s->key,s->plane,s,&im,&mem,&fd);
#endif
    SH(share_prepare(s));w=s->work;
    if(!reused){
    VkExternalMemoryImageCreateInfo ext={S(EXTERNAL_MEMORY_IMAGE_CREATE_INFO),.handleTypes=VK_EXTERNAL_MEMORY_HANDLE_TYPE_OPAQUE_FD_BIT};
    VkImageCreateInfo ci={S(IMAGE_CREATE_INFO),.pNext=&ext,.imageType=VK_IMAGE_TYPE_2D,.format=VK_FORMAT_R8G8B8A8_UNORM,.extent={s->w,s->h,1},.mipLevels=1,.arrayLayers=1,.samples=VK_SAMPLE_COUNT_1_BIT,.tiling=VK_IMAGE_TILING_OPTIMAL,.usage=VK_IMAGE_USAGE_TRANSFER_DST_BIT|VK_IMAGE_USAGE_COLOR_ATTACHMENT_BIT|VK_IMAGE_USAGE_SAMPLED_BIT};
    SH(w->CreateImage(dev,&ci,0,&im));VkMemoryRequirements req;w->GetImageMemoryRequirements(dev,im,&req);
    VkMemoryDedicatedAllocateInfo ded={S(MEMORY_DEDICATED_ALLOCATE_INFO),.image=im};
    VkExportMemoryAllocateInfo exp={S(EXPORT_MEMORY_ALLOCATE_INFO),.pNext=&ded,.handleTypes=ext.handleTypes};
    VkMemoryAllocateInfo ai={S(MEMORY_ALLOCATE_INFO),.pNext=&exp,.allocationSize=req.size};
    for(;ai.memoryTypeIndex<props.memoryTypeCount;ai.memoryTypeIndex++){
        VkMemoryPropertyFlags f=props.memoryTypes[ai.memoryTypeIndex].propertyFlags;
        if((req.memoryTypeBits&(1u<<ai.memoryTypeIndex)) && (f&VK_MEMORY_PROPERTY_DEVICE_LOCAL_BIT) && !(f&VK_MEMORY_PROPERTY_HOST_VISIBLE_BIT))break;
    }
    if(ai.memoryTypeIndex==props.memoryTypeCount){r=VK_ERROR_FEATURE_NOT_PRESENT;goto done;}
    SH(w->AllocateMemory(dev,&ai,0,&mem));SH(w->BindImageMemory(dev,im,mem,0));
    VkMemoryGetFdInfoKHR fi={S(MEMORY_GET_FD_INFO_KHR),.memory=mem,.handleType=ext.handleTypes};
    SH(w->GetMemoryFdKHR(dev,&fi,&fd));if(fd<0){r=VK_ERROR_INVALID_EXTERNAL_HANDLE;goto done;}
    }
    VkCommandBuffer cmd=w->cmd;VkCommandBufferBeginInfo bi={S(COMMAND_BUFFER_BEGIN_INFO),.flags=VK_COMMAND_BUFFER_USAGE_ONE_TIME_SUBMIT_BIT};SH(w->BeginCommandBuffer(cmd,&bi));
    VkImageMemoryBarrier bs[2]={{S(IMAGE_MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_MEMORY_WRITE_BIT,.dstAccessMask=VK_ACCESS_TRANSFER_READ_BIT,.oldLayout=source_layout,.newLayout=VK_IMAGE_LAYOUT_TRANSFER_SRC_OPTIMAL,.srcQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.dstQueueFamilyIndex=VK_QUEUE_FAMILY_IGNORED,.image=s->im,.subresourceRange={VK_IMAGE_ASPECT_COLOR_BIT,0,1,0,1}}};
    bs[1]=bs[0];bs[1].image=im;bs[1].oldLayout=VK_IMAGE_LAYOUT_UNDEFINED;bs[1].newLayout=VK_IMAGE_LAYOUT_TRANSFER_DST_OPTIMAL;bs[1].srcAccessMask=0;bs[1].dstAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT;
    if(reused){bs[1].oldLayout=VK_IMAGE_LAYOUT_GENERAL;bs[1].srcQueueFamilyIndex=VK_QUEUE_FAMILY_EXTERNAL;bs[1].dstQueueFamilyIndex=0;}
    w->CmdPipelineBarrier(cmd,VK_PIPELINE_STAGE_ALL_COMMANDS_BIT,VK_PIPELINE_STAGE_TRANSFER_BIT,0,0,NULL,0,NULL,2,bs);
    VkImageSubresourceLayers layer={VK_IMAGE_ASPECT_COLOR_BIT,0,0,1};
    if(fused || system_window==2){VkImageCopy copy={.srcSubresource=layer,.dstSubresource=layer,.extent={s->w,s->h,1}};w->CmdCopyImage(cmd,s->im,bs[0].newLayout,im,bs[1].newLayout,1,&copy);}
    else { /* normal broker import vertically normalizes its GL producer input */
        VkImageBlit bl={.srcSubresource=layer,.dstSubresource=layer,.srcOffsets={{0,(int)s->h,0},{(int)s->w,0,1}},.dstOffsets={{0,0,0},{(int)s->w,(int)s->h,1}}};
        w->CmdBlitImage(cmd,s->im,bs[0].newLayout,im,bs[1].newLayout,1,&bl,VK_FILTER_NEAREST);
    }
    bs[0].oldLayout=bs[0].newLayout;bs[0].newLayout=source_layout;bs[0].srcAccessMask=VK_ACCESS_TRANSFER_READ_BIT;bs[0].dstAccessMask=0;
    bs[1].oldLayout=bs[1].newLayout;bs[1].newLayout=VK_IMAGE_LAYOUT_GENERAL;bs[1].srcAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT;bs[1].dstAccessMask=0;bs[1].srcQueueFamilyIndex=0;bs[1].dstQueueFamilyIndex=VK_QUEUE_FAMILY_EXTERNAL;
    w->CmdPipelineBarrier(cmd,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_PIPELINE_STAGE_BOTTOM_OF_PIPE_BIT,0,0,NULL,0,NULL,2,bs);
    SH(w->EndCommandBuffer(cmd));
    sub.commandBufferCount=1;sub.pCommandBuffers=&cmd;SH(w->QueueSubmit(q,1,&sub,w->fence));*consumed=1;
    r=w->WaitForFences(dev,1,&w->fence,VK_TRUE,UINT64_MAX);
    if(r!=VK_SUCCESS){
        /* Completion is unknown after a failed wait. Retain the snapshot and report the
         * submission state to the caller. */
        w->held_image=im;w->held_mem=mem;im=VK_NULL_HANDLE;mem=VK_NULL_HANDLE;
        *uncertain=1;LOG("shared completion not confirmed: %d",r);goto done;
    }
#ifdef DZN_SF_RENDERENGINE
    if(system_window==2){if(sf_store(s,fd,im,mem)){im=0;mem=0;r=VK_SUCCESS;}else r=VK_ERROR_INITIALIZATION_FAILED;goto done;}
#endif
    struct frame_frame p={.magic=FRAME_MAGIC,.phase=fused?(system_window?SYSTEM_WINDOW_SYSTEM_WINDOW:APP_WINDOW_WINDOW):LAYER_INPUT_PUBLISH,.width=s->w,.height=s->h,.stride=s->stride,.serial=atomic_fetch_add(&serial_no,1)+1,.buffer_id=s->key,.nonempty=fused,.alpha_fix=(s->token<<2)|(s->ticks?2u:0u)};
    if(frame_matches_display(s->w,s->h)) p.sample=LAYER_DISPLAY_SIZED;
    struct frame_frame rep={0};int rights[3]={fd,w->ready,s->plane};
    sd=layer_input_connect();r=VK_ERROR_INITIALIZATION_FAILED;
    if(sd<0||!frame_packet(sd,&p,rights,3,1))goto done;
    *uncertain=1;
    if(!frame_packet(sd,&rep,NULL,0,0)||rep.buffer_id!=p.buffer_id||rep.serial!=p.serial)goto done;
    if(rep.phase!=LAYER_INPUT_OK){if(rep.phase==LAYER_INPUT_REJECT)*uncertain=0;goto done;}
    s->confirmed=!!(rep.sample&(system_window?SYSTEM_WINDOW_CAN_CHECK:APP_WINDOW_CAN_IMPORT));s->ticks++;s->owned=0;
    r=VK_SUCCESS;
done:
    if(sd>=0)close(sd);if(fd>=0)close(fd);
    if(im)D(DestroyImage)(dev,im,0);if(mem)D(FreeMemory)(dev,mem,0);
    return r;
#undef SH
}

static VkResult shared_frame(Slot *s,VkQueue q,VkSubmitInfo sub,int *consumed,int *uncertain)
{ return share_snapshot(s,q,sub,consumed,uncertain,VK_IMAGE_LAYOUT_PRESENT_SRC_KHR,0); }
