/* Buffer release ends Weston's use of the Wayland object. On destruction of
 * a retired offer, fence the GPU reads; signal the producer's lease when the
 * fence completes. Closing the lease without a signal leaves the texture retired. */
#include <sys/socket.h>
struct texture_return {
    struct wl_event_source *timer;
    struct wl_listener shutdown;
    EGLDisplay display;
    EGLSync sync;
    int fd, polls;
};
static unsigned pending_returns;
static void return_drop(struct texture_return *r)
{
    wl_list_remove(&r->shutdown.link);
    wl_event_source_remove(r->timer);
    eglDestroySync(r->display,r->sync);
    close(r->fd); free(r); --pending_returns;
}
static void return_shutdown(struct wl_listener *l,void *unused)
{
    struct texture_return *r=wl_container_of(l,r,shutdown);
    return_drop(r);
}
static int return_poll(void *data)
{
    struct texture_return *r=data;
    EGLint v=eglClientWaitSync(r->display,r->sync,0,0);
    if(v==EGL_CONDITION_SATISFIED) {
        uint64_t one=1;
        (void)send(r->fd,&one,sizeof(one),MSG_DONTWAIT|MSG_NOSIGNAL);
    } else if(v==EGL_TIMEOUT_EXPIRED && ++r->polls<32 &&
              wl_event_source_timer_update(r->timer,1)==0) return 0;
    return_drop(r); return 0;
}
static void arm_return(struct weston_texture_offer *o,struct wl_client *c)
{
    if(!o || !o->lease_plus_one || !o->retired || !o->physical ||
       !o->wb || o->wb->busy_count || pending_returns>=32 ||
       eglGetCurrentDisplay()!=o->display || eglGetCurrentContext()!=o->context) return;
    struct wl_event_loop *loop=wl_display_get_event_loop(wl_client_get_display(c));
    struct texture_return *r=calloc(1,sizeof(*r));
    if(!r)return;
    r->display=o->display;
    r->sync=eglCreateSync(r->display,EGL_SYNC_FENCE,NULL);
    if(!r->sync) {free(r);return;}
    r->timer=wl_event_loop_add_timer(loop,return_poll,r);
    if(!r->timer) {eglDestroySync(r->display,r->sync);free(r);return;}
    r->fd=o->lease_plus_one-1; o->lease_plus_one=0; ++pending_returns;
    r->shutdown.notify=return_shutdown; wl_event_loop_add_destroy_listener(loop,&r->shutdown);
    glFlush();
    return_poll(r);
}
