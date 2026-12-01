#include "gl-init.h"
#include "gpu.h"
#include <assert.h>

int main(int argc, char **argv)
{
    /* EGL needs libgallium at load time. Refuse to mix EGL state from its
     * bundled driver with entry points from a second copy. */
    int large=argc==3 && !strcmp(argv[2],"--large");
    if (argc != 2 && !large) { fprintf(stderr, "Usage: %s /path/to/libgallium.so [--large]\n", argv[0]); return 2; }
    if (!dlopen(argv[1], RTLD_NOW | RTLD_NOLOAD)) { fprintf(stderr, "EGL did not load the requested Gallium library: %s\n", argv[1]); return 1; }
    assert(init_gl() && init_input());
    int (*snapshot)(int,int,int *,void **,int,int64_t *)=dlsym(RTLD_DEFAULT,"texture_cache_export_target");
    int (*read_copy)(void *,void *,unsigned)=dlsym(RTLD_DEFAULT,"physical_snapshot_read");
    void (*drop)(void *)=dlsym(RTLD_DEFAULT,"physical_snapshot_drop");
    int (*bind)(int,unsigned,int,int,void *,uint64_t,uint64_t,unsigned,int *)=dlsym(RTLD_DEFAULT,"texture_cache_bind_input");
    void (*forget)(void *)=dlsym(RTLD_DEFAULT,"texture_cache_forget_image");
    __typeof__(&glClearColor) color=(void *)eglGetProcAddress("glClearColor");
    assert(snapshot && read_copy && drop && bind && forget && color);
    GLuint src, sample;
    GenTextures(1,&src); GenTextures(1,&sample);
    BindFramebuffer(GL_FRAMEBUFFER,fbo);
    /* Test cases, not display modes. First enable preallocation without a
     * resize, then change only the height, then transpose the same area. */
    static const struct { int w,h,prepare; } cases[] = {
        {1281,721,0}, {1281,721,1}, {1281,719,1}, {719,1281,1}
    };
    enum { repeats=3, frame_count=repeats*(sizeof(cases)/sizeof(cases[0])) };
    void *held[frame_count]={0};
    int waits[frame_count],textures[frame_count],hits=0;
    puts("frame,enabled,create_ns,submit_ns,handle_ns,spare");
    for(int i=0;i<frame_count;i++) {
        int k=i/repeats, w=cases[k].w, h=cases[k].h;
        BindTexture(GL_TEXTURE_2D,src);
        TexImage2D(GL_TEXTURE_2D,0,GL_RGBA8,w,h,0,GL_RGBA,GL_UNSIGNED_BYTE,NULL);
        FramebufferTexture2D(GL_FRAMEBUFFER,GL_COLOR_ATTACHMENT0,GL_TEXTURE_2D,src,0);
        assert(CheckFramebufferStatus(GL_FRAMEBUFFER)==GL_FRAMEBUFFER_COMPLETE);
        color((i+1)/255.f,0,1,1); Clear(GL_COLOR_BUFFER_BIT);
        int fds[2]; int64_t t[4]={0};
        assert(!snapshot(w,h,fds,&held[i],cases[k].prepare,t));
        textures[i]=fds[0]; waits[i]=fds[1];
        hits+=t[3];
        printf("%d,%d,%lld,%lld,%lld,%d\n",i,cases[k].prepare,(long long)t[0],(long long)t[1],(long long)t[2],(int)t[3]);
        usleep(8000);
    }
    assert(hits>0);
    for(int i=frame_count-1;i>=0;i--) {
        int k=i/repeats, w=cases[k].w, h=cases[k].h;
        struct pollfd pf={.fd=waits[i],.events=POLLIN};
        assert(poll(&pf,1,2000)==1 && pf.revents&POLLIN);
        uint32_t *pixels=malloc((size_t)w*h*4);
        assert(read_copy(held[i],pixels,w));
        uint32_t expected=0xffff0000u+(unsigned)i+1;
        for(int j=0;j<w*h;j++) assert(pixels[j]==expected);
        free(pixels);
        int hit;
        for(int j=0;j<3;j++) {
            if(j==2) forget(held);
            BindTexture(GL_TEXTURE_2D,sample);
            assert(bind(textures[i],GL_TEXTURE_2D,w,h,held,1,i+1,i,&hit) && hit==(j==1));
            FramebufferTexture2D(GL_FRAMEBUFFER,GL_COLOR_ATTACHMENT0,GL_TEXTURE_2D,sample,0);
            uint32_t rgba=0;
            ReadPixels(0,0,1,1,GL_RGBA,GL_UNSIGNED_BYTE,&rgba);
            assert(rgba==expected);
        }
        drop(held[i]); close(textures[i]); close(waits[i]);
    }
    forget(held);
    if(large) {
        /* A row split catches wrong pitch even if two adjacent rows have
         * the same background. Symmetric top/bottom bands work with either
         * framebuffer orientation while still testing the row dimension. */
        __typeof__(&glScissor) scissor=(void*)eglGetProcAddress("glScissor");
        __typeof__(&glEnable) enable=(void*)eglGetProcAddress("glEnable");
        __typeof__(&glDisable) disable=(void*)eglGetProcAddress("glDisable");
        const unsigned sizes[][3]={{3840,2160,3904},{2160,3840,2176},{7680,4320,8256}};
        assert(scissor && enable && disable);
        const unsigned limit=ACC_SHARED_MAX_AXIS;
        assert(input_layout(limit,limit,limit));
        assert(!input_layout(limit+1,16,limit+1) && !input_layout(16,limit+1,16));
        assert(!input_layout(7680,4320,7679) && !input_layout(16,16,UINT32_MAX));
        for(unsigned k=0;k<sizeof(sizes)/sizeof(*sizes);k++) {
            unsigned w=sizes[k][0], h=sizes[k][1], stride=sizes[k][2];
            assert(input_layout(w,h,stride));
            BindTexture(GL_TEXTURE_2D,src);
            TexImage2D(GL_TEXTURE_2D,0,GL_RGBA8,w,h,0,GL_RGBA,GL_UNSIGNED_BYTE,NULL);
            FramebufferTexture2D(GL_FRAMEBUFFER,GL_COLOR_ATTACHMENT0,GL_TEXTURE_2D,src,0);
            assert(CheckFramebufferStatus(GL_FRAMEBUFFER)==GL_FRAMEBUFFER_COMPLETE);
            color(0,0,1,1); Clear(GL_COLOR_BUFFER_BIT);
            enable(GL_SCISSOR_TEST); scissor(w/2,3,w-w/2,h-6);
            color(1,0,0,1); Clear(GL_COLOR_BUFFER_BIT); disable(GL_SCISSOR_TEST);
            int fd[2],hit; void *res=NULL;
            int64_t times[4]={0};
            /* Wait for an actual background spare at this size. Keep the
             * successful allocation for the two pixel/padding checks below. */
            for(int attempt=0;;attempt++) {
                assert(!snapshot(w,h,fd,&res,1,times));
                if(times[3]) break;
                struct pollfd warm={.fd=fd[1],.events=POLLIN};
                assert(poll(&warm,1,5000)==1 && (warm.revents&POLLIN));
                close(fd[0]); close(fd[1]); drop(res); res=NULL;
                assert(attempt<32); usleep(10000);
            }
            struct pollfd pf={.fd=fd[1],.events=POLLIN};
            assert(poll(&pf,1,5000)==1 && (pf.revents&POLLIN));
            size_t bytes=(size_t)stride*h*4;
            uint32_t *pixels=malloc(bytes); assert(pixels);
            for(int pass=0;pass<2;pass++) {
                memset(pixels,0x5a,bytes);
                if(!pass) assert(read_copy(res,pixels,stride));
                else {
                    BindTexture(GL_TEXTURE_2D,sample);
                    assert(bind(fd[0],GL_TEXTURE_2D,w,h,held,k+10,1,1,&hit));
                    FramebufferTexture2D(GL_FRAMEBUFFER,GL_COLOR_ATTACHMENT0,GL_TEXTURE_2D,sample,0);
                    assert(CheckFramebufferStatus(GL_FRAMEBUFFER)==GL_FRAMEBUFFER_COMPLETE);
                    PixelStorei(GL_PACK_ROW_LENGTH,stride);
                    ReadPixels(0,0,w,h,GL_RGBA,GL_UNSIGNED_BYTE,pixels);
                    PixelStorei(GL_PACK_ROW_LENGTH,0); assert(GetError()==GL_NO_ERROR);
                }
                for(unsigned y=0;y<h;y++) for(unsigned x=0;x<stride;x++) {
                    uint32_t expected=x>=w ? 0x5a5a5a5au :
                        (x>=w/2 && y>=3 && y<h-3 ? 0xff0000ffu : 0xffff0000u);
                    if(pixels[(size_t)y*stride+x]!=expected) {
                        fprintf(stderr,"Mismatch: %ux%u stride=%u pass=%d x=%u y=%u\n",w,h,stride,pass,x,y);
                        return 1;
                    }
                }
            }
            free(pixels); forget(held); drop(res); close(fd[0]); close(fd[1]);
            printf("PASS: preallocated target, shared import and mirror %ux%u stride=%u including padding\n",w,h,stride);
        }
    }
    EGLDisplay d=eglGetCurrentDisplay(); EGLContext ctx=eglGetCurrentContext();
    eglMakeCurrent(d,EGL_NO_SURFACE,EGL_NO_SURFACE,EGL_NO_CONTEXT);
    assert(eglDestroyContext(d,ctx)); eglTerminate(d);
}
