/* The SurfaceFlinger executable selects the physical-display backend. SystemUI and
 * Launcher use the UI backend; other clients use the application backend. */
#include <hardware/hwvulkan.h>
#include <dlfcn.h>
#include <errno.h>
#include <pthread.h>
#include <string.h>
#include <unistd.h>

#include <fcntl.h>
#include <unistd.h>
#include <string.h>
#include <pthread.h>
static int acc_role;
static pthread_once_t acc_once=PTHREAD_ONCE_INIT;
static void acc_identify(void){
 char n[128];int fd=open("/proc/self/cmdline",O_RDONLY|O_CLOEXEC);if(fd<0)return;
 ssize_t z=read(fd,n,sizeof(n));close(fd);if(z<=0||!memchr(n,0,z))return;
 acc_role=!strcmp(n,"com.android.systemui")?1:!strcmp(n,"com.android.launcher3")?2:0;
}
static int acc_ui_role(void){pthread_once(&acc_once,acc_identify);return acc_role;}

static pthread_once_t once = PTHREAD_ONCE_INIT;
static hw_module_t *backend;
static void load_backend(void) {
    char path[128];
    ssize_t len = readlink("/proc/self/exe", path, sizeof(path));
    if (len < 0) return;
    const char sf[] = "/system/bin/surfaceflinger";
    int compositor = len == (ssize_t)sizeof(sf)-1 && !memcmp(path,sf,sizeof(sf)-1);
    const char *regular="/vendor/lib64/hw/acc-dzn-app.so";
    void *so = dlopen(compositor?"/vendor/lib64/hw/acc-dzn-sf.so":
                      (acc_ui_role()?"/vendor/lib64/hw/acc-dzn-ui.so":regular),RTLD_NOW|RTLD_LOCAL);
    if(!so && !compositor && acc_ui_role())so=dlopen(regular,RTLD_NOW|RTLD_LOCAL);
    if (!so) return;
    hw_module_t *m = dlsym(so, HAL_MODULE_INFO_SYM_AS_STR);
    if (!m || m->tag != HARDWARE_MODULE_TAG || !m->id || strcmp(m->id, HWVULKAN_HARDWARE_MODULE_ID) ||
        !m->methods || !m->methods->open) { dlclose(so); return; }
    backend = m; /* HAL is process-lifetime. */
}
static int open_backend(const hw_module_t *module, const char *id, hw_device_t **out) {
    (void)module;
    if (!out || !id || strcmp(id, HWVULKAN_DEVICE_0)) return -EINVAL;
    pthread_once(&once, load_backend);
    return backend ? backend->methods->open(backend, id, out) : -ENOENT;
}
static hw_module_methods_t methods = {.open = open_backend};
__attribute__((visibility("default"))) hwvulkan_module_t HAL_MODULE_INFO_SYM = {
    .common = {.tag = HARDWARE_MODULE_TAG, .module_api_version = HWVULKAN_MODULE_API_VERSION_0_1,
               .hal_api_version = HARDWARE_HAL_API_VERSION, .id = HWVULKAN_HARDWARE_MODULE_ID,
               .name = "ACC DZN system dispatcher", .author = "ACC", .methods = &methods}
};
