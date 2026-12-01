/* Access SF's GPU-only gralloc buffer through its verified single linear minigbm plane. */
#include <linux/dma-buf.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <dlfcn.h>
#include <cutils/native_handle.h>
#include "state.h"
#define SF_CC(a,b,c,d) ((unsigned)(a)|((unsigned)(b)<<8)|((unsigned)(c)<<16)|((unsigned)(d)<<24))
typedef struct {uint32_t ah,cc,bytes;VkFormat vk;} SfFormat;
static const SfFormat sf_formats[]={
 {1,SF_CC('A','B','2','4'),4,VK_FORMAT_R8G8B8A8_UNORM},
 {5,SF_CC('A','R','2','4'),4,VK_FORMAT_B8G8R8A8_UNORM},
 {2,SF_CC('X','B','2','4'),4,VK_FORMAT_R8G8B8A8_UNORM},
 {0x16,SF_CC('A','B','4','H'),8,VK_FORMAT_R16G16B16A16_SFLOAT},
};
static const SfFormat* sf_format(unsigned f){for(unsigned j=0;j<sizeof(sf_formats)/sizeof(sf_formats[0]);j++)if(sf_formats[j].ah==f)return sf_formats+j;return NULL;}
typedef struct {const native_handle_t *(*handle)(const AHardwareBuffer*);void**mapper;
 int(*id)(void*,const void*,uint64_t*),(*mod)(void*,const void*,uint64_t*),(*fmt)(void*,const void*,uint32_t*);} SfMapper;
static SfMapper sf_mapper;static pthread_once_t sf_once=PTHREAD_ONCE_INIT;
static void sf_mapper_init(void){void*n=dlopen("libnativewindow.so",RTLD_NOW);void*u=dlopen("libui.so",RTLD_NOW);
 if(n && dlsym(n,"_ZN7android9SingletonINS_19GraphicBufferMapperEE9sInstanceE"))u=n; if(!n||!u)return;sf_mapper=(SfMapper){dlsym(n,"AHardwareBuffer_getNativeHandle"),dlsym(u,"_ZN7android9SingletonINS_19GraphicBufferMapperEE9sInstanceE"),dlsym(u,"_ZN7android19GraphicBufferMapper11getBufferIdEPK13native_handlePm"),dlsym(u,"_ZN7android19GraphicBufferMapper22getPixelFormatModifierEPK13native_handlePm"),dlsym(u,"_ZN7android19GraphicBufferMapper20getPixelFormatFourCCEPK13native_handlePj")};}
typedef struct {int fd;uint64_t id;struct stat st;unsigned stride,bytes;size_t len;void *map;} SfPlane;
static int sf_plane(SfPlane*z,AHardwareBuffer*a,int writable){
 AHardwareBuffer_Desc b;AHardwareBuffer_describe(a,&b);const SfFormat*f=sf_format(b.format);
 if(!f||b.layers!=1||b.usage&AHARDWAREBUFFER_USAGE_PROTECTED_CONTENT||!b.height||!b.width||b.stride<b.width||b.stride>SIZE_MAX/f->bytes/b.height)return 0;
 pthread_once(&sf_once,sf_mapper_init);SfMapper m=sf_mapper;
 if(!m.handle||!m.id||!m.mod||!m.fmt||!m.mapper||!*m.mapper){LOG("SF mapper unavailable");return 0;}
 const native_handle_t*h=m.handle(a);uint64_t mod=~0ull;uint32_t cc=0;
 if(!h||h->numFds<1||m.id(*m.mapper,h,&z->id)||!z->id||m.mod(*m.mapper,h,&mod)||mod||m.fmt(*m.mapper,h,&cc)||cc!=f->cc){LOG("SF layout fmt=%08x expected=%08x mod=%llx id=%llu",cc,f->cc,(unsigned long long)mod,(unsigned long long)z->id);return 0;}
 z->fd=h->data[0];z->stride=b.stride;z->bytes=f->bytes;z->len=(size_t)b.stride*b.height*f->bytes;
 if(fstat(z->fd,&z->st)||z->st.st_size<(off_t)z->len)return 0;
 z->map=mmap(NULL,z->len,PROT_READ|(writable?PROT_WRITE:0),MAP_SHARED,z->fd,0);return z->map!=MAP_FAILED;
}
static int sf_sync(int fd,uint64_t flags){struct dma_buf_sync s={.flags=flags};int rc;do{rc=ioctl(fd,DMA_BUF_IOCTL_SYNC,&s);}while(rc<0&&errno==EINTR);return !rc;}
/* Use streaming stores for uploads: the GPU is the next reader of the destination. */
static void sf_upload_bytes(void*dst,const void*src,size_t bytes){
#if defined(__x86_64__)
 if (bytes >= 1024*1024 && !((uintptr_t)dst & 63)){
   const unsigned char *s=src;unsigned char *d=dst;
   for(;bytes>=64;bytes-=64,s+=64,d+=64){
     __asm__ volatile("movdqu (%0), %%xmm0; movdqu 16(%0), %%xmm1;"
       "movdqu 32(%0), %%xmm2; movdqu 48(%0), %%xmm3;"
       "movntdq %%xmm0,(%1); movntdq %%xmm1,16(%1);"
       "movntdq %%xmm2,32(%1); movntdq %%xmm3,48(%1)"
       : : "r"(s),"r"(d) : "xmm0","xmm1","xmm2","xmm3","memory");
   }
   if(bytes)memcpy(d,s,bytes);
   __asm__ volatile("sfence" ::: "memory");
   return;
 }
#endif
 memcpy(dst,src,bytes);
}
static VkResult sf_rows(SfPlane*z,int write,void*linear,unsigned w,unsigned h){
 /* Request the current generation's CPU mirror before reading a plane published lazily
  * by an EGL producer. */
 if(!write){struct input_stamp m=lookup_stamp(z->id,&z->st);if(m.magic==LAYER_INPUT_STAMP+1){
 struct frame_frame rep={0};if(layer_input_request(LAYER_INPUT_CPU,z->id,z->fd,m,&rep,NULL)!=LAYER_INPUT_OK)return BAD;
 }}
 int rw=write?DMA_BUF_SYNC_WRITE:DMA_BUF_SYNC_READ;if(!sf_sync(z->fd,DMA_BUF_SYNC_START|rw))return BAD;
 size_t row=(size_t)w*z->bytes;
 if(z->stride==w){if(write)memcpy(z->map,linear,row*h);else sf_upload_bytes(linear,z->map,row*h);}
 else for(unsigned y=0;y<h;y++){char*p=(char*)z->map+(size_t)z->stride*z->bytes*y;char*g=(char*)linear+row*y;if(write)memcpy(p,g,row);else memcpy(g,p,row);}
 return sf_sync(z->fd,DMA_BUF_SYNC_END|rw)?VK_SUCCESS:BAD;
}
