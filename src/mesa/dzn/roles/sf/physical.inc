/* Publish SurfaceFlinger's CLIENT target alongside its synchronized linear plane. Each
 * export identifies one generation; a GPU completion acknowledgement makes its texture
 * eligible for reuse. */
#include "transport.h"
#include <sys/eventfd.h>
typedef struct {uint64_t id;dev_t devno;ino_t ino;unsigned w,h,stride,serial;int fd,lease_plus_one,handed;VkImage im;VkDeviceMemory mem;} SfPublished;
static SfPublished sf_cache[16];static unsigned sf_next,sf_serial,sf_gets;
static pthread_mutex_t sf_cache_lock=PTHREAD_MUTEX_INITIALIZER;
static int sf_listener=-1,sf_wake=-1;static pthread_t sf_thread;
static void sf_reply(int sd){
 struct frame_frame f={0};int plane=-1,reply=-1,lease=-1;
 if(!physical_peer(sd,"init.svc_debug_pid.vendor.hwcomposer-2-1")||!frame_packet(sd,&f,&plane,1,0))return;
 struct stat st;int ok=!fstat(plane,&st);close(plane);if(!ok||!f.buffer_id||(f.phase!=PHYSICAL_GET&&f.phase!=PHYSICAL_GET_LEASE&&f.phase!=PHYSICAL_CPU))return;
 pthread_mutex_lock(&sf_cache_lock);
 if(f.phase!=PHYSICAL_CPU)for(unsigned j=0;j<16;j++){SfPublished*x=sf_cache+j;
 if(x->id==f.buffer_id&&x->devno==st.st_dev&&x->ino==st.st_ino){
 reply=fcntl(x->fd,F_DUPFD_CLOEXEC,3);
 if(reply>=0){
    if(x->lease_plus_one){close(x->lease_plus_one-1);x->lease_plus_one=0;}
    int sv[2];
    if(!x->handed && f.phase==PHYSICAL_GET_LEASE &&
       !socketpair(AF_UNIX,SOCK_SEQPACKET|SOCK_CLOEXEC|SOCK_NONBLOCK,0,sv)){
       x->lease_plus_one=sv[0]+1;lease=sv[1];}
    x->handed=1;f.width=x->w;f.height=x->h;f.stride=x->stride;f.serial=x->serial;f.sample=getpid();}
 break;}}
 pthread_mutex_unlock(&sf_cache_lock);
 f.phase=lease>=0?PHYSICAL_LEASED:reply>=0?PHYSICAL_GPU:PHYSICAL_MIRROR;
 int rights[2]={reply,lease};
 if(frame_packet(sd,&f,rights,lease>=0?2:reply>=0,1)&&reply>=0&&((++sf_gets<=4)||!(sf_gets%100)))LOG("SF physical handed=%u seq=%u",sf_gets,f.serial);
 if(lease>=0)close(lease);if(reply>=0)close(reply);
}
static void *sf_serve(void*arg){
 struct pollfd p[2]={{sf_listener,POLLIN,0},{sf_wake,POLLIN,0}};
 for(;;){int n=poll(p,2,-1);if(n<0&&errno==EINTR)continue;if(n<1||p[1].revents||p[0].revents&(POLLERR|POLLHUP|POLLNVAL))break;
 if(p[0].revents&POLLIN){int c=accept4(sf_listener,NULL,NULL,SOCK_CLOEXEC);if(c>=0){physical_timeout(c);sf_reply(c);close(c);}}}return NULL;
}
static void sf_drop_generation(SfPublished old){
 if(!old.id)return;
 if(old.lease_plus_one)close(old.lease_plus_one-1);
 close(old.fd);D(DestroyImage)(dev,old.im,NULL);D(FreeMemory)(dev,old.mem,NULL);
}
/* Take the entry out of the lookup table before checking its lease. The linear plane
 * remains available while the next generation is prepared. */
static int sf_take(uint64_t id,int plane,Slot*s,VkImage*im,VkDeviceMemory*mem,int*fd){
 struct stat st;if(!id||fstat(plane,&st))return 0;
 SfPublished old={0};
 pthread_mutex_lock(&sf_cache_lock);
 for(unsigned i=0;i<16;i++){
   SfPublished*x=sf_cache+i;
   if(x->id==id&&x->ino==st.st_ino&&x->devno==st.st_dev){old=*x;*x=(SfPublished){0};break;}
 }
 pthread_mutex_unlock(&sf_cache_lock);
 uint64_t ack=0;
 if(s&&old.id&&s->w==old.w&&s->h==old.h&&s->stride==old.stride&&old.lease_plus_one&&
    recv(old.lease_plus_one-1,&ack,sizeof(ack),MSG_DONTWAIT|MSG_TRUNC)==sizeof(ack)&&ack==1){
    close(old.lease_plus_one-1);*im=old.im;*mem=old.mem;*fd=old.fd;return 1;
 }
 sf_drop_generation(old);return 0;
}
static int sf_store(Slot*s,int fd,VkImage im,VkDeviceMemory mem){
 int copy=fcntl(fd,F_DUPFD_CLOEXEC,3);struct stat st;if(copy<0)return 0;if(fstat(s->plane,&st)){close(copy);return 0;}
 pthread_mutex_lock(&sf_cache_lock);
 if(sf_listener<0){
 char pid[PROP_VALUE_MAX]={0};
 if(getuid()!=1000 || __system_property_get("init.svc_debug_pid.surfaceflinger",pid)<=0 || atoi(pid)!=getpid())goto fail;
 struct sockaddr_un a;socklen_t len=physical_address(&a);int l=socket(AF_UNIX,SOCK_SEQPACKET|SOCK_CLOEXEC|SOCK_NONBLOCK,0);
 if(l<0||bind(l,(void*)&a,len)||listen(l,16)){if(l>=0)close(l);goto fail;}
 sf_listener=l;sf_wake=eventfd(0,EFD_CLOEXEC|EFD_NONBLOCK);
 if(sf_wake<0||pthread_create(&sf_thread,NULL,sf_serve,NULL)){close(l);sf_listener=-1;if(sf_wake>=0)close(sf_wake);sf_wake=-1;goto fail;}}
 SfPublished*x=NULL;for(unsigned i=0;i<16;i++)if(sf_cache[i].id==s->key&&sf_cache[i].ino==st.st_ino&&sf_cache[i].devno==st.st_dev){x=sf_cache+i;break;}
 if(!x)x=sf_cache+(sf_next++%16);SfPublished old=*x;
 *x=(SfPublished){s->key,st.st_dev,st.st_ino,s->w,s->h,s->stride,++sf_serial,copy,0,0,im,mem};pthread_mutex_unlock(&sf_cache_lock);sf_drop_generation(old);return 1;
fail:pthread_mutex_unlock(&sf_cache_lock);close(copy);return 0;
}
static void sf_forget_target(uint64_t id,int plane){sf_take(id,plane,NULL,NULL,NULL,NULL);}
static void sf_stop(void){if(sf_listener>=0){eventfd_write(sf_wake,1);pthread_join(sf_thread,NULL);close(sf_listener);close(sf_wake);sf_listener=sf_wake=-1;}
 for(unsigned i=0;i<16;i++){sf_drop_generation(sf_cache[i]);sf_cache[i]=(SfPublished){0};}}
