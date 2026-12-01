#include "loader_so.c"
#include <hardware/hwvulkan.h>
static hwvulkan_device_t haldev;
static int halopen(const hw_module_t *m,const char *id,hw_device_t **out){
 if (!id || strcmp(id,HWVULKAN_DEVICE_0) || !out) return -EINVAL;
 fprintf(stderr,"ACC_DZN_HAL: open id=%s pid=%d\n",id,getpid());
 ldr_logw_init();
#ifndef ACC_DZN_SYSTEM
 ensure_writable_home();
#endif
 load_skip_list();
 /* Load the WSL driver stack into the guest ELF namespace, then obtain the
  * Vulkan entry points from the DZN ICD mapped in that same namespace. */
 const char *paths[]={ACC_GUEST_RUNTIME "/libdxcore.so",ACC_GUEST_RUNTIME "/libd3d12core.so",ACC_GUEST_RUNTIME "/libd3d12.so",ACC_DZN_PATH};
 lib_t *l=NULL;
 for(int i=0;i<4;i++)if(!(l=load_so(paths[i])))return -ENOENT;
 PFN_vkGetInstanceProcAddr p=(PFN_vkGetInstanceProcAddr)guest_export(l,"vk_icdGetInstanceProcAddr");
 if(!p)return -ENOSYS;
 haldev.GetInstanceProcAddr=p; haldev.CreateInstance=(PFN_vkCreateInstance)p(NULL,"vkCreateInstance");
 haldev.EnumerateInstanceExtensionProperties=(PFN_vkEnumerateInstanceExtensionProperties)p(NULL,"vkEnumerateInstanceExtensionProperties");
 if(!haldev.CreateInstance || !haldev.EnumerateInstanceExtensionProperties)return -ENOSYS;
 haldev.common.tag=HARDWARE_DEVICE_TAG; haldev.common.version=HWVULKAN_DEVICE_API_VERSION_0_1;haldev.common.module=(hw_module_t*)m;
 extern void install_narrow(hwvulkan_device_t*);install_narrow(&haldev);
 extern void wsi_setup(hwvulkan_device_t*);wsi_setup(&haldev);
 fprintf(stderr,"ACC_DZN_HAL: DZN ICD table ready\n");*out=&haldev.common;return 0;
}
static hw_module_methods_t meth={.open=halopen};
__attribute__((visibility("default"))) hwvulkan_module_t HMI={.common={.tag=HARDWARE_MODULE_TAG,.module_api_version=HWVULKAN_MODULE_API_VERSION_0_1,.hal_api_version=HARDWARE_HAL_API_VERSION,.id=HWVULKAN_HARDWARE_MODULE_ID,.name="ACC Dozen offscreen",.author="ACC",.methods=&meth}};
