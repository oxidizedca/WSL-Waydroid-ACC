/* Guest mappings live for the process lifetime. Bionic pins the shim for TLS
 * destructors; guest process finalizers are registered and run by DSO owner here. */
extern void *__dso_handle;
extern int __cxa_thread_atexit_impl(void (*)(void *),void *,void *);
extern int __cxa_atexit(void (*)(void *),void *,void *);
static int shim_cxa_thread_atexit_impl(void (*fn)(void *),void *arg,void *guest){
    (void)guest;return __cxa_thread_atexit_impl(fn,arg,&__dso_handle);
}
struct guest_exit_fn { void (*fn)(void *); void *arg,*owner; struct guest_exit_fn *next; };
static pthread_mutex_t guest_exit_lock=PTHREAD_MUTEX_INITIALIZER;
static struct guest_exit_fn *guest_exits;
static int guest_exit_hook;
static void shim_cxa_finalize(void *owner) {
    for(;;) {
        pthread_mutex_lock(&guest_exit_lock);
        struct guest_exit_fn **p=&guest_exits;
        while(*p && owner && (*p)->owner!=owner)p=&(*p)->next;
        struct guest_exit_fn *entry=*p;
        if(entry)*p=entry->next;
        pthread_mutex_unlock(&guest_exit_lock);
        if(!entry)return;
        void (*fn)(void*)=entry->fn;void *arg=entry->arg;free(entry);
        fn(arg); /* registrations and recursive finalize are both legal */
    }
}
static int shim_cxa_atexit(void (*fn)(void *),void *arg,void *owner) {
    struct guest_exit_fn *e=malloc(sizeof *e);if(!e)return -1;
    pthread_mutex_lock(&guest_exit_lock);
    if(!guest_exit_hook && __cxa_atexit(shim_cxa_finalize,NULL,&__dso_handle)){
        pthread_mutex_unlock(&guest_exit_lock);free(e);return -1;
    }
    guest_exit_hook=1;*e=(struct guest_exit_fn){fn,arg,owner,guest_exits};guest_exits=e;
    pthread_mutex_unlock(&guest_exit_lock);return 0;
}
