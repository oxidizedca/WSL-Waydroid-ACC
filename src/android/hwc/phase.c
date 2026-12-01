/* Adjust primary-display vsync timing at the HWC1 callback boundary. The
 * vendor composer retains its rendering, fence and buffer ownership. */
#define _GNU_SOURCE
#include <android/native_window.h>
#define HAL_TRANSFORM_FLIP_H ANATIVEWINDOW_TRANSFORM_MIRROR_HORIZONTAL
#define HAL_TRANSFORM_FLIP_V ANATIVEWINDOW_TRANSFORM_MIRROR_VERTICAL
#define HAL_TRANSFORM_ROT_90 ANATIVEWINDOW_TRANSFORM_ROTATE_90
#define HAL_TRANSFORM_ROT_180 ANATIVEWINDOW_TRANSFORM_ROTATE_180
#define HAL_TRANSFORM_ROT_270 ANATIVEWINDOW_TRANSFORM_ROTATE_270
#include <hardware/hwcomposer.h>
#include <sys/system_properties.h>
#include <sys/resource.h>
#include <dlfcn.h>
#include <errno.h>
#include <pthread.h>
#include <stdint.h>
#include <time.h>
#include <string.h>
#include <stdatomic.h>
static int64_t now_ns(void){struct timespec t;if(clock_gettime(CLOCK_MONOTONIC,&t))return -1;return (int64_t)t.tv_sec*1000000000+t.tv_nsec;}
static pthread_mutex_t mu=PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t cv;
static pthread_t thread;
static hwc_composer_device_1_t *device;
static const hwc_procs_t *client;
static void (*reg0)(hwc_composer_device_1_t*,const hwc_procs_t*);
static int (*evt0)(hwc_composer_device_1_t*,int,int,int);
static int (*close0)(hw_device_t*);
static int enabled,mode,stop,working;
static int64_t T,deadline,anchor,raw,prev;
#ifdef CLOCK_TEST
static _Atomic int request;
static int setting(void){return atomic_load(&request);}
#else
static int setting(void){char s[PROP_VALUE_MAX];return __system_property_get("debug.acc.hwc.phase",s)==1&&(s[0]=='1'||s[0]=='2')?s[0]-'0':0;}
#endif
static void reset(void){working=0;deadline=anchor=raw=prev=0;pthread_cond_signal(&cv);}
/* Enter and return with mu held. Drop it during the callback because the
 * adapter can reenter from its present path. */
static void fire(int disp,int64_t t){
 const hwc_procs_t *c=client;
 pthread_mutex_unlock(&mu);
 if(c && c->vsync)c->vsync(c,disp,t);
 pthread_mutex_lock(&mu);
}
static void dispatch(const hwc_procs_t*p,int d,int64_t stamp){
 (void)p;pthread_mutex_lock(&mu);
 if(d!=HWC_DISPLAY_PRIMARY){fire(d,stamp);goto out;}
 if(!enabled||stop)goto out;
 int m=setting();if(m!=mode){reset();mode=m;}
 if(!mode||stamp<=0){fire(d,stamp);goto out;}
 raw=stamp;
 if(!working){
  anchor=prev=stamp;deadline=stamp+T;working=1;pthread_cond_signal(&cv);fire(d,stamp);
 }else if(stamp>anchor && stamp-anchor>=T/2){anchor=stamp;}
out:pthread_mutex_unlock(&mu);
}
static void *clock_main(void*ctx){
 (void)ctx;pthread_setname_np(pthread_self(),"acc-vsync");(void)setpriority(PRIO_PROCESS,0,-8);
 pthread_mutex_lock(&mu);
 while(!stop){
  if(!working){pthread_cond_wait(&cv,&mu);continue;}
  struct timespec t={deadline/1000000000,deadline%1000000000};
  int e=pthread_cond_timedwait(&cv,&mu,&t);if(!working||stop||!e||e==EINTR)continue;
  int64_t n=now_ns();if(e!=ETIMEDOUT||n<0||n-raw>3*T){reset();continue;}
  if(n<deadline)continue;
  /* Report real wake time. No extrapolated past timestamps or catch-up events. */
  int64_t target=deadline;
  int emit=n-prev>=T/2;
  target+=(1+(n-deadline)/T)*T;
  if(target-n<T/2)target+=T;
  if(mode==1 && anchor>0 && n>=anchor && n-anchor<=2*T){
   int64_t phase=(anchor-target)%T;
   if(phase>T/2)phase-=T;else if(phase< -T/2)phase+=T;
   const int64_t cap=T/16;target+=phase>cap?cap:(phase< -cap?-cap:phase);
  }
  deadline=target;
  if(emit){prev=n;fire(HWC_DISPLAY_PRIMARY,n);}
 }
 pthread_mutex_unlock(&mu);return 0;
}
/* The HWC1 client owns callbacks for the registration lifetime. In particular
 * hotplug may re-enter the HAL and cannot be called with the timing lock held. */
static void inv(const hwc_procs_t*p){(void)p;pthread_mutex_lock(&mu);const hwc_procs_t*c=client;pthread_mutex_unlock(&mu);if(c&&c->invalidate)c->invalidate(c);}
static void hot(const hwc_procs_t*p,int d,int on){(void)p;pthread_mutex_lock(&mu);const hwc_procs_t*c=client;pthread_mutex_unlock(&mu);if(c&&c->hotplug)c->hotplug(c,d,on);}
static const hwc_procs_t proxy={.invalidate=inv,.vsync=dispatch,.hotplug=hot};
static void reg(hwc_composer_device_1_t*d,const hwc_procs_t*p){pthread_mutex_lock(&mu);client=p;reset();pthread_mutex_unlock(&mu);reg0(d,p?&proxy:NULL);}
static int evt(hwc_composer_device_1_t*d,int disp,int type,int v){
 if(disp!=HWC_DISPLAY_PRIMARY||type!=HWC_EVENT_VSYNC||(v!=0&&v!=1))return evt0(d,disp,type,v);
 int rc=evt0(d,disp,type,v);if(rc)return rc;
 pthread_mutex_lock(&mu);if(enabled!=v){enabled=v;reset();}pthread_mutex_unlock(&mu);return 0;
}
static int close1(hw_device_t*d){
 pthread_mutex_lock(&mu);stop=1;enabled=0;reset();pthread_mutex_unlock(&mu);pthread_join(thread,NULL);
 /* No more synthetic events; keep the static callback storage alive through
  * the delegated close. A second open is intentionally left unwrapped. */
 return close0(d);
}
static int install(hwc_composer_device_1_t*d,int64_t period){
 if(!d||device||!d->eventControl||!d->registerProcs||!d->common.close||period<1000000||period>100000000)return 0;
 pthread_condattr_t attr;if(pthread_condattr_init(&attr))return 0;
 int rc=pthread_condattr_setclock(&attr,CLOCK_MONOTONIC);if(!rc)rc=pthread_cond_init(&cv,&attr);pthread_condattr_destroy(&attr);if(rc)return 0;
 T=period;device=d;reg0=d->registerProcs;evt0=d->eventControl;close0=d->common.close;
 if(pthread_create(&thread,NULL,clock_main,NULL)){device=NULL;pthread_cond_destroy(&cv);return 0;}
 d->registerProcs=reg;d->eventControl=evt;d->common.close=close1;return 1;
}
#ifndef CLOCK_TEST
static int open1(const hw_module_t*m,const char*name,hw_device_t**out){
 (void)m;void*lib=dlopen("/vendor/lib64/hw/hwcomposer.phase-parent.so",RTLD_NOW|RTLD_LOCAL);if(!lib)return -ENOENT;
 hw_module_t*base=dlsym(lib,HAL_MODULE_INFO_SYM_AS_STR);if(!base||!base->methods||!base->methods->open)return -ENODEV;
 int rc=base->methods->open(base,name,out);if(rc||!*out)return rc;
 hwc_composer_device_1_t*d=(void*)*out;uint32_t cfg=0;size_t nc=1;uint32_t attr[]={HWC_DISPLAY_VSYNC_PERIOD,HWC_DISPLAY_NO_ATTRIBUTE};int32_t v=0;
 if(d->getDisplayConfigs && d->getDisplayAttributes && !d->getDisplayConfigs(d,0,&cfg,&nc)&& nc==1 &&
   !d->getDisplayAttributes(d,0,cfg,attr,&v))install(d,v);
 return rc;
}
static hw_module_methods_t ops={.open=open1};
hwc_module_t HAL_MODULE_INFO_SYM={.common={.tag=HARDWARE_MODULE_TAG,.module_api_version=HWC_MODULE_API_VERSION_0_1,.hal_api_version=HARDWARE_HAL_API_VERSION,.id=HWC_HARDWARE_MODULE_ID,.name="Phase diagnostic",.author="WSL-Waydroid-ACC",.methods=&ops}};
#endif
