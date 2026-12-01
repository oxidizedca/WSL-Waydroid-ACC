/* Select the staging-pool policy for this UI process. */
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

static int ac_enabled(void){return acc_ui_role()==1;}
/* Pool the process's mapped transfer buffers. The byte budget counts returned buffers
 * ready for another transfer. */
static struct {Staging s;VkDeviceSize n;VkBufferUsageFlags u;unsigned age;} ac_idle[12];
static VkDeviceSize ac_bytes;
static unsigned ac_age;
static pthread_mutex_t ac_mu=PTHREAD_MUTEX_INITIALIZER;
static VkResult ac_get(Staging*s,VkDeviceSize n,VkBufferUsageFlags u,int enabled){
 if(enabled && ac_enabled()){pthread_mutex_lock(&ac_mu);
 for(unsigned j=0;j<12;j++)if(ac_idle[j].n==n&&ac_idle[j].u==u){*s=ac_idle[j].s;ac_idle[j].n=0;ac_bytes-=n;pthread_mutex_unlock(&ac_mu);return VK_SUCCESS;}
 pthread_mutex_unlock(&ac_mu);}return st_make(s,n,u);
}
static void ac_put(Staging*s,VkDeviceSize n,VkBufferUsageFlags u){
 const VkDeviceSize limit=64ULL*1024*1024;
 if(!s->ptr||!n||n>limit/2||!ac_enabled()){st_drop(s);return;}
 Staging old[12];unsigned count=0;
 pthread_mutex_lock(&ac_mu);unsigned i=0;
 for(;;){unsigned victim=12;
 for(i=0;i<12;i++)if(!ac_idle[i].n)break;
 if(i<12&&ac_bytes<=limit-n)break;
 for(unsigned j=0;j<12;j++)if(ac_idle[j].n&&(victim==12||ac_age-ac_idle[j].age>ac_age-ac_idle[victim].age))victim=j;
 old[count++]=ac_idle[victim].s;ac_bytes-=ac_idle[victim].n;ac_idle[victim].n=0;
 }
 ac_idle[i].s=*s;ac_idle[i].n=n;ac_idle[i].u=u;ac_idle[i].age=++ac_age;ac_bytes+=n;*s=(Staging){0};pthread_mutex_unlock(&ac_mu);
 for(unsigned j=0;j<count;j++)st_drop(old+j);
}
static void ac_drain(void){for(unsigned j=0;j<12;j++)if(ac_idle[j].n){st_drop(&ac_idle[j].s);ac_idle[j].n=0;}ac_bytes=0;}

