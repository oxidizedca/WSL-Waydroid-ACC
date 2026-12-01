/* x86_64 adapter for the Waydroid vendor HAL.
 * The device and buffer structures mirror the vendor HAL layout.
 * All three selected strategies must match before enabling our shm writer. */
#define _GNU_SOURCE
#include <android/native_window.h>
/* Map the Android window transform flags to their HAL names. */
#define HAL_TRANSFORM_FLIP_H ANATIVEWINDOW_TRANSFORM_MIRROR_HORIZONTAL
#define HAL_TRANSFORM_FLIP_V ANATIVEWINDOW_TRANSFORM_MIRROR_VERTICAL
#define HAL_TRANSFORM_ROT_90 ANATIVEWINDOW_TRANSFORM_ROTATE_90
#define HAL_TRANSFORM_ROT_180 ANATIVEWINDOW_TRANSFORM_ROTATE_180
#define HAL_TRANSFORM_ROT_270 ANATIVEWINDOW_TRANSFORM_ROTATE_270
#include <hardware/hwcomposer.h>
#include <android/log.h>
#include <dlfcn.h>
#include <errno.h>
#include <fcntl.h>
#include <pthread.h>
#include <stdbool.h>
#include <sys/system_properties.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <sys/time.h>
#include <sys/un.h>
#include "frame.h"

struct wbuffer {
    void *wl_buffer;
    buffer_handle_t handle;
    uint32_t height, width, stride, format;
    bool is_shm;
    void *pixels;
    int size;
};
typedef void (*shm_writer)(void *, struct wbuffer *);
struct waydroid_device {
    hwc_composer_device_1_t base;
    const hwc_procs_t *procs;
    pthread_t vsync_thread, binder_thread, egl_worker_thread;
    int32_t period;
    void *display;
    void *metadata, *create_buffer;
    shm_writer update;
};
struct rect { int32_t left, top, right, bottom; };
static void **mapper;
static int (*mapper_lock)(void *, buffer_handle_t, unsigned, const struct rect *, void **);
static int (*mapper_unlock)(void *, buffer_handle_t, void *);
static shm_writer original;
#define LOG(...) __android_log_print(ANDROID_LOG_INFO, "frame-HWC", __VA_ARGS__)

static int (*mapper_id)(void *,buffer_handle_t,uint64_t *);
static int (*get_fourcc)(void *,buffer_handle_t,uint32_t *);
static int (*get_modifier)(void *,buffer_handle_t,uint64_t *);
static int (*get_usage)(void *,buffer_handle_t,uint64_t *);
static __typeof__(((hwc_composer_device_1_t *)0)->prepare) vendor_prepare;

#include "policy.h"
static int prepare(hwc_composer_device_1_t *dev,size_t count,hwc_display_contents_1_t **lists)
{
    hwc_display_contents_1_t *d=count && lists ? lists[HWC_DISPLAY_PRIMARY] : NULL;
    int result;
    if(d && *mapper && group_physical(d,dev,count,lists,&result)) return result;
    return vendor_prepare(dev,count,lists);
}

/* Select RGBA writer inputs by buffer membership in the primary display's active layer set. */
static __thread const hwc_display_contents_1_t *active_layers;
static bool active_color_layer(buffer_handle_t handle)
{
    if(!handle || !active_layers || !get_usage || !get_fourcc || !get_modifier || !*mapper) return false;
    for(size_t i=0;i<active_layers->numHwLayers;i++) {
        const hwc_layer_1_t *l=&active_layers->hwLayers[i];
        if(l->handle!=handle || (l->flags&HWC_IS_CURSOR_LAYER) ||
           (l->compositionType!=HWC_FRAMEBUFFER && l->compositionType!=HWC_OVERLAY &&
            l->compositionType!=HWC_FRAMEBUFFER_TARGET)) continue;
        uint64_t usage=0,modifier=0; uint32_t fourcc=0;
        return !get_usage(*mapper,handle,&usage) && !(usage&GRALLOC_USAGE_PROTECTED) &&
               !get_fourcc(*mapper,handle,&fourcc) && fourcc==0x34324241u &&
               !get_modifier(*mapper,handle,&modifier) && modifier==0;
    }
    return false;
}

#include "present.h"
#include "recovery.h"

static void update(void *display,struct wbuffer *b)
{
    if(client_target_attach_client(b) || layer_input_recover_device(b)) return;
    struct stat plane_stat;
    bool physical=physical_handle && b->handle==physical_handle;
    if (!b->is_shm || b->format!=1 || !b->pixels || !*mapper ||
        !acc_shared_layout(b->width,b->height,b->stride) || b->size<=0 ||
        (uint64_t)b->width*b->height*4!=(unsigned)b->size ||
        (!physical && (!input_shape(b->width,b->height) || !active_color_layer(b->handle))) ||
        !b->handle || b->handle->numFds<1 || fstat(b->handle->data[0],&plane_stat) ||
        plane_stat.st_size<(off_t)((size_t)b->stride*b->height*4)) {
        original(display,b);return;
    }
    const struct rect bounds={0,0,b->width,b->height};
    void *pixels=NULL;
    if(mapper_lock(*mapper,b->handle,GRALLOC_USAGE_SW_READ_OFTEN,&bounds,&pixels)) {
        original(display,b);return;
    }
    if(!pixels) {mapper_unlock(*mapper,b->handle,NULL);original(display,b);return;}
    if(weston_texture_present(display,b,pixels)) {
        mapper_unlock(*mapper,b->handle,NULL);
        return;
    }
    /* One view is shared by HWC, RenderEngine, screenshots and other Android readers. */
    for(unsigned y=0;y<b->height;y++) {
        const uint32_t *src=(const uint32_t*)pixels+(size_t)y*b->stride;
        uint32_t *dst=(uint32_t*)b->pixels+(size_t)y*b->width;
        for(unsigned x=0;x<b->width;x++) {
            uint32_t c=src[x]; dst[x]=(c&0xff00ff00u)|((c>>16)&255u)|((c&255u)<<16);
        }
    }
    mapper_unlock(*mapper,b->handle,NULL);
}

static int open_device(const hw_module_t *module, const char *name, hw_device_t **out)
{
    (void)module;
    void *lib = dlopen("/vendor/lib64/hw/hwcomposer.vendor-base.so", RTLD_NOW | RTLD_LOCAL);
    hw_module_t *base = lib ? dlsym(lib, HAL_MODULE_INFO_SYM_AS_STR) : NULL;
    if (!base || !base->methods || !base->methods->open) return -ENODEV;
    base->dso = lib;
    int rc = base->methods->open(base, name, out);
    if (rc || !*out) return rc ? rc : -ENODEV;
    struct waydroid_device *dev = (struct waydroid_device *)*out;
    void *(*select_meta)(int) = dlsym(lib,"_ZN15gralloc_handler31select_get_buffer_metadata_implE11GrallocType");
    void *(*select_create)(void *,int) = dlsym(lib,"_ZN15gralloc_handler25select_create_buffer_implEP7display11GrallocType");
    shm_writer (*select_update)(int) = dlsym(lib,"_ZN15gralloc_handler29select_update_shm_buffer_implE11GrallocType");
    void *ui = dlopen("libui.so", RTLD_NOW | RTLD_LOCAL);
    if (ui) {
        mapper = dlsym(ui,"_ZN7android9SingletonINS_19GraphicBufferMapperEE9sInstanceE");
        mapper_id = dlsym(ui,"_ZN7android19GraphicBufferMapper11getBufferIdEPK13native_handlePm");
        get_fourcc = dlsym(ui,"_ZN7android19GraphicBufferMapper20getPixelFormatFourCCEPK13native_handlePj");
        get_modifier = dlsym(ui,"_ZN7android19GraphicBufferMapper22getPixelFormatModifierEPK13native_handlePm");
        get_usage = dlsym(ui,"_ZN7android19GraphicBufferMapper8getUsageEPK13native_handlePm");
        mapper_lock = dlsym(ui,"_ZN7android19GraphicBufferMapper4lockEPK13native_handlejRKNS_4RectEPPv");
        mapper_unlock = dlsym(ui,"_ZN7android19GraphicBufferMapper6unlockEPK13native_handlePNS_4base14unique_fd_implINS4_13DefaultCloserEEE");
    }
    if (mapper && mapper_id && mapper_lock && mapper_unlock && select_meta && select_create && select_update &&
        dev->metadata == select_meta(3) && dev->update == select_update(3) &&
        dev->create_buffer == select_create(dev->display,3)) {
        weston_texture_install(lib,dev);
        original = dev->update;
        dev->update = update;
        if(get_usage && dev->base.prepare) {
            vendor_prepare=dev->base.prepare;
            dev->base.prepare=prepare;
        }
        LOG("initialized default gralloc shm writer uid=%d", getuid());
    } else LOG("using original gralloc writer; ABI or backend differs");
    return 0;
}
static hw_module_methods_t methods = {.open = open_device};
hwc_module_t HAL_MODULE_INFO_SYM = {.common = {
    .tag = HARDWARE_MODULE_TAG, .module_api_version = HWC_MODULE_API_VERSION_0_1,
    .hal_api_version = HARDWARE_HAL_API_VERSION, .id = HWC_HARDWARE_MODULE_ID,
    .name = "Waydroid shared-texture composer", .author = "WSL-Waydroid-ACC", .methods = &methods
}};
