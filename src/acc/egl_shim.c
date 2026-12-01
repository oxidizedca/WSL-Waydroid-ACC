/* Android EGL entry points render into Mesa pbuffers. Window swaps publish the result to
 * an Android buffer; CPU presentation reads the pbuffer when the shared paths decline the
 * frame. */
#define _GNU_SOURCE
#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <android/native_window.h>
#include <android/rect.h>
#include <dlfcn.h>
#include <stdarg.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/syscall.h>
#include <sys/stat.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <android/log.h>
#include <pthread.h>

static const char *proc_name(void);

extern void *egl_img_create(unsigned int target, void *buffer, const void *attribs);
extern int   egl_img_destroy(void *img);
extern int   egl_img_target_texture(unsigned int target, void *img);

/* The ANGLE bridge presents a Mesa readback through an EGL-connected Android window. */
extern int   ab_enabled(void);
extern void *ab_view_create(void *window, int w, int h);
extern int   ab_view_frame(void *st, const unsigned char *rgba, int w, int h);
extern void  ab_view_destroy(void *st);
extern int   ab_is_busy(void);
extern void *ab_angle_gles_proc(const char *n);
extern void  egl_img_flush_all(void);

extern uintptr_t shim_fwd_eglQueryContext(uintptr_t, uintptr_t, uintptr_t, uintptr_t,
                                          uintptr_t, uintptr_t, uintptr_t, uintptr_t);

extern int   glibc_ldr_init(void);
extern void *glibc_ldr_display(void);
extern void *glibc_ldr_proc(const char *name);

static const char *proc_name(void) {
    static char nm[64];
    if (nm[0]) return nm;
    nm[0] = '?'; nm[1] = 0;
    int fd = open("/proc/self/cmdline", O_RDONLY);
    if (fd >= 0) {
        char b[64];
        ssize_t n = read(fd, b, sizeof b - 1);
        close(fd);
        if (n > 0) {
            b[n] = 0;
            for (ssize_t i = 0; i < n; i++) if (b[i] == '\0') { b[i] = 0; break; }
            snprintf(nm, sizeof nm, "%s", b);
        }
    }
    return nm;
}

/* Zygote preloads EGL before forking. Driver initialization belongs in the child process
 * because Mesa and the UMD start worker threads. */
static int g_is_zygote = -1;
static int shim_is_zygote(void) {
    if (g_is_zygote >= 0) return g_is_zygote;
    g_is_zygote = 0;
    int fd = open("/proc/self/cmdline", O_RDONLY);
    if (fd >= 0) {
        char b[256];
        ssize_t n = read(fd, b, sizeof b - 1);
        close(fd);
        if (n > 0) { b[n] = 0; if (strstr(b, "zygote")) g_is_zygote = 1; }
    }
    return g_is_zygote;
}

/* The optional ANGLE dispatch selects the original libraries for application processes.
 * SurfaceFlinger uses the Mesa bridge. */
static void *g_angle_egl, *g_angle_gles2, *g_angle_gles1;
static int g_dispatch = -1;
/* ANGLE initializes its dispatch table in eglInitialize. */
static int g_angle_ready;

static int proc_is_surfaceflinger(void) {
    int fd = open("/proc/self/cmdline", O_RDONLY);
    if (fd < 0) return 0;
    char b[256];
    ssize_t n = read(fd, b, sizeof b - 1);
    close(fd);
    if (n <= 0) return 0;
    b[n] = 0;
    return strstr(b, "surfaceflinger") != NULL;
}

static int shim_use_angle(void) {
    if (g_dispatch >= 0) return g_dispatch;
    g_dispatch = 0;
    if (access("/data/local/tmp/angle_apps", R_OK) == 0 && !proc_is_surfaceflinger()) {
        g_angle_egl   = dlopen("libEGL_angle_orig.so", RTLD_NOW | RTLD_LOCAL);
        g_angle_gles2 = dlopen("libGLESv2_angle_orig.so", RTLD_NOW | RTLD_LOCAL);
        g_angle_gles1 = dlopen("libGLESv1_CM_angle_orig.so", RTLD_NOW | RTLD_LOCAL);
        if (g_angle_egl) {
            g_dispatch = 1;
        } else {
            printf("[shim] ANGLE orig dlopen failed (%s); fallback to our stack\n", dlerror());
        }
    }
    return g_dispatch;
}

static void *angle_sym(const char *n) {
    void *p = g_angle_egl ? dlsym(g_angle_egl, n) : NULL;
    if (!p && g_angle_gles2) p = dlsym(g_angle_gles2, n);
    if (!p && g_angle_gles1) p = dlsym(g_angle_gles1, n);
    return p;
}

static void *P(const char *n) {
    if (shim_use_angle()) {
        void *p = angle_sym(n);
        if (p) return p;
    }
    return glibc_ldr_proc(n);
}
#define GLE(n, t) ((t)P(n))

/* Mesa exposes GLES dispatch stubs through eglGetProcAddress. */
static void *GLP(const char *n) {
    typedef __eglMustCastToProperFunctionPointerType (*F)(const char *);
    static F getproc;
    if (!getproc) getproc = (F)P("eglGetProcAddress");
    void *p = getproc ? (void *)getproc(n) : NULL;
    if (!p) p = P(n);
    return p;
}
static void (*g_real_texsub)(unsigned, int, int, int, int, int, unsigned, unsigned, const void *);
extern void egl_img_bitmap_subimage(unsigned, int, int, int, int, int, unsigned, unsigned, const void *);
static void bitmap_texsubimage2d(unsigned target, int level, int x, int y, int w, int h,
                                 unsigned format, unsigned type, const void *pixels) {
    if (!g_real_texsub) g_real_texsub = GLP("glTexSubImage2D");
    if (!g_real_texsub) return;
    g_real_texsub(target, level, x, y, w, h, format, type, pixels);
    egl_img_bitmap_subimage(target, level, x, y, w, h, format, type, pixels);
}

__attribute__((visibility("default")))
void *egl_shim_gl_proc(const char *n) {
    if (ab_is_busy()) {
        void *p = ab_angle_gles_proc(n);
        if (p) return p;
    }
    if (shim_use_angle()) {
        void *p = g_angle_gles2 ? dlsym(g_angle_gles2, n) : NULL;
        if (!p && g_angle_gles1) p = dlsym(g_angle_gles1, n);
        if (!p) p = angle_sym(n);
        return p;
    }
    if (n && !strcmp(n, "glTexSubImage2D")) return (void *)bitmap_texsubimage2d;
    void *p = GLP(n);
    return p;
}

/* Capture while the application's draw surface is current; swap may run after the binding
 * changes. */
void egl_shim_capture_frame(EGLSurface surf);
EGLBoolean eglSwapBuffersWithDamageKHR(EGLDisplay dpy, EGLSurface surf,
                                       const EGLint *rects, EGLint n_rects);


#define SHIM_MAX_SURF 64

typedef struct {
    EGLSurface egl_surf; /* Mesa pbuffer handle and surface table key. */
    EGLint     w, h;
    int        is_window;
    ANativeWindow *win;
    int owns_window_connection;
    unsigned frame_serial, frame_verified;
    int layer_input_ready,layer_input_gpu,layer_input_visible,layer_input_w,layer_input_h; unsigned layer_input_token; int application_app_sampled;
    int previous_shared;
    unsigned window_retry_retry_legacy; /* Early GPU allocation failed on this surface. */
    void      *ab;      /* ANGLE presenter for this window. */
    EGLDisplay dpy;
    EGLConfig  cfg;
    /* Last CPU capture for this surface, in tightly packed RGBA rows. */
    unsigned char *last;
    size_t         last_sz;
} shim_surf_t;

static shim_surf_t g_surf[SHIM_MAX_SURF];
static int g_nsurf;


static void *g_target_bits;
extern void *glibc_ldr_display(void);
static int   g_target_stride;
static int   g_target_w, g_target_h;

#include "rgba-copy.h"
#include "scratch.h"

static shim_surf_t *surf_find(EGLSurface s) {
    for (int i = 0; i < g_nsurf; i++)
        if (g_surf[i].egl_surf == s) return &g_surf[i];
    return NULL;
}

static shim_surf_t *surf_add(EGLSurface s, EGLint w, EGLint h, int is_window, ANativeWindow *win) {
    if (!s || g_nsurf >= SHIM_MAX_SURF) {
        static int full_n;
        if (full_n < 8) {
            full_n++;
            __android_log_print(ANDROID_LOG_WARN, "d3d12shim", "surf_add FULL pid=%d comm=%s nsurf=%d surf=%p %dx%d win=%p",
               (int)getpid(), proc_name(), g_nsurf, (void *)s, w, h, (void *)win);
        }
        return NULL;
    }
    shim_surf_t *e = &g_surf[g_nsurf++];
    memset(e, 0, sizeof(*e));
    e->egl_surf = s; e->w = w; e->h = h; e->is_window = is_window; e->win = win; e->ab = NULL;
    return e;
}

static void surf_del(EGLSurface s) {
    int i = -1;
    for (int k = 0; k < g_nsurf; k++)
        if (g_surf[k].egl_surf == s) { i = k; break; }
    if (i < 0) return;
    /* Move the last live entry into the gap, transferring ownership of its saved frame. */
    free(g_surf[i].last);
    int last = --g_nsurf;
    if (i != last) g_surf[i] = g_surf[last];
    memset(&g_surf[last], 0, sizeof(g_surf[0]));
}

static int (*p_ANativeWindow_lock)(ANativeWindow *, ANativeWindow_Buffer *, ARect *);
static int (*p_ANativeWindow_unlockAndPost)(ANativeWindow *);
static int (*p_ANativeWindow_getWidth)(ANativeWindow *);
static int (*p_ANativeWindow_getHeight)(ANativeWindow *);
static int g_android_probed;

static void probe_android(void) {
    if (g_android_probed) return;
    g_android_probed = 1;
    void *h = dlopen("libandroid.so", RTLD_NOW);
    if (!h) { printf("[shim] libandroid.so not found, window path disabled\n"); return; }
    p_ANativeWindow_lock = (int (*)(ANativeWindow *, ANativeWindow_Buffer *, ARect *))dlsym(h, "ANativeWindow_lock");
    p_ANativeWindow_unlockAndPost = (int (*)(ANativeWindow *))dlsym(h, "ANativeWindow_unlockAndPost");
    p_ANativeWindow_getWidth = (int (*)(ANativeWindow *))dlsym(h, "ANativeWindow_getWidth");
    p_ANativeWindow_getHeight = (int (*)(ANativeWindow *))dlsym(h, "ANativeWindow_getHeight");
}

/* GL readback starts at the bottom row; the Android destination starts at the top and may
 * have row padding. */
static void blit_flip(const unsigned char *src, int w, int h,
                      unsigned char *dst, int stride) {
    size_t row = (size_t)w * 4;
    for (int y = 0; y < h; y++)
        memcpy(dst + (size_t)(h - 1 - y) * (size_t)stride, src + (size_t)y * row, row);
}

#include "direct.h"
#include "window.h"
/* shared_export_readbuffer and glReadPixels both use the default read
 * renderbuffer. Only substitute a tight client-memory RGBA read. */
static int quickstep_read_is_tight(int width)
{
    typedef const unsigned char *(*GetStringFn)(unsigned);
    typedef void (*GetIntegerFn)(unsigned,int *);
    GetStringFn string=(GetStringFn)GLP("glGetString");
    GetIntegerFn integer=(GetIntegerFn)GLP("glGetIntegerv");
    const char *version=string ? (const char *)string(0x1f02) : NULL;
    if (!integer || !version || strncmp(version,"OpenGL ES 3.",12)) return 0;
    int pbo=-1, row=-1, skip_rows=-1, skip_pixels=-1, read_fb=-1;
    integer(0x88ed,&pbo);         /* GL_PIXEL_PACK_BUFFER_BINDING */
    integer(0x0d02,&row);         /* GL_PACK_ROW_LENGTH */
    integer(0x0d03,&skip_rows);
    integer(0x0d04,&skip_pixels);
    integer(0x8caa,&read_fb);     /* GL_READ_FRAMEBUFFER_BINDING */
    return !read_fb && !pbo && (!row || row==width) && !skip_rows && !skip_pixels;
}

static int present(EGLDisplay dpy, shim_surf_t *e) {
    int direct=0;
    int zero_input = 0;

    static void (*glFinish_)(void);
    static void (*glReadPixels_)(int, int, int, int, unsigned, unsigned, void *);
    static void (*glPixelStorei_)(unsigned, int);
    if (!glFinish_) glFinish_ = (void (*)(void))GLP("glFinish");
    if (!glReadPixels_) glReadPixels_ =
        (void (*)(int, int, int, int, unsigned, unsigned, void *))GLP("glReadPixels");
    if (!glPixelStorei_) glPixelStorei_ = (void (*)(unsigned, int))GLP("glPixelStorei");
    if (!glFinish_ || !glReadPixels_ || !glPixelStorei_) {
        static int miss;
        if (miss < 3) { miss++;
            __android_log_print(ANDROID_LOG_WARN, "d3d12shim", "present: gl proc MISSING finish=%p readpix=%p pixelstore=%p",
               (void *)glFinish_, (void *)glReadPixels_, (void *)glPixelStorei_); }
        return EGL_FALSE;
    }

    int w = e->w, h = e->h;
    int allow_clear = e->application_app_sampled && e->layer_input_w == w && e->layer_input_h == h;
    struct sb_slot *sbs __attribute__((cleanup(release_scratch))) = NULL;
    unsigned char *scratch = NULL;
    int scratch_failed = 0;
    size_t need;
    if (!rgba8_plane_bytes(w,h,w,&need)) return EGL_FALSE;
    glFinish_();
    glPixelStorei_(0x0D05 /*GL_PACK_ALIGNMENT*/, 4);
    /* Readback uses tightly packed rows starting at the first pixel of scratch. */
    glPixelStorei_(0x0D02 /*GL_PACK_ROW_LENGTH*/, 0);
    glPixelStorei_(0x0D03 /*GL_PACK_SKIP_ROWS*/, 0);
    glPixelStorei_(0x0D04 /*GL_PACK_SKIP_PIXELS*/, 0);

    static __thread EGLContext t_rctx;
    static __thread EGLSurface t_rsurf;
    static __thread EGLDisplay t_rdpy;
    static __thread void *t_rmc;
    static __thread int t_rneed;

    int d_bind = -1;
    /* Save the caller's binding before making the presentation pbuffer current. */
    extern void *egl_shim_thread_ctx(void);
    extern void *egl_shim_thread_draw(void);
    void *prev_ctx  = egl_shim_thread_ctx();
    void *prev_surf = egl_shim_thread_draw();
    {
        typedef EGLContext (*GC)(void);
        typedef EGLBoolean (*MC)(EGLDisplay, EGLSurface, EGLSurface, EGLContext);
        typedef EGLSurface (*GCUR)(EGLint);
        GC gc = GLE("eglGetCurrentContext", GC);
        MC mc = GLE("eglMakeCurrent", MC);
        GCUR gcur = GLE("eglGetCurrentSurface", GCUR);
        EGLContext cctx = gc ? gc() : EGL_NO_CONTEXT;
        EGLSurface csurf = gcur ? gcur(0x3058 /*EGL_DRAW*/) : EGL_NO_SURFACE;
        if (mc) {
            typedef EGLDisplay (*GD)(void);
            EGLDisplay pdpy = e->dpy;
            if (!pdpy) { GD gd = GLE("eglGetCurrentDisplay", GD); if (gd) pdpy = gd(); }
            static EGLContext own_ctx;
            static EGLConfig  own_cfg;
            static EGLDisplay own_dpy;
            /* Cache the readback context by display and config. */
            if (pdpy && e->cfg) {
                if (!own_ctx || own_cfg != e->cfg || own_dpy != pdpy) {
                    typedef EGLContext (*CC)(EGLDisplay, EGLConfig, EGLContext, const EGLint *);
                    CC cc = GLE("eglCreateContext", CC);
                    if (cc) {
                        const EGLint attr[] = { 0x3098 /*EGL_CONTEXT_CLIENT_VERSION*/, 2, EGL_NONE };
                        EGLContext c = cc(pdpy, e->cfg, EGL_NO_CONTEXT, attr);
                        if (c) { own_ctx = c; own_cfg = e->cfg; own_dpy = pdpy; }
                    }
                }
            }
            /* Launcher readback uses the auxiliary context; other processes use the
             * caller's context. */
            static int launcher_proc = -1;
            if (launcher_proc < 0) {
                char cb[64] = { 0 };
                int fdc = open("/proc/self/comm", O_RDONLY);
                if (fdc >= 0) {
                    int nrd = (int)read(fdc, cb, sizeof cb - 1);
                    close(fdc);
                    if (nrd > 0) { char *nl = strchr(cb, '\n'); if (nl) *nl = 0; }
                }
                launcher_proc = (strstr(cb, "launcher3") != NULL);
            }
            
            EGLContext bind_ctx = own_ctx && launcher_proc ? own_ctx : cctx;
            if (bind_ctx && pdpy) {
                EGLBoolean ok;
                /* Bind the pbuffer directly so its default framebuffer retains the
                 * rendered contents. */
                ok = mc(pdpy, e->egl_surf, e->egl_surf, bind_ctx);
                d_bind = ok ? 1 : 0;
                if (ok) {
                    glFinish_();
                    t_rneed = 1;
                    t_rctx = cctx; t_rsurf = csurf; t_rdpy = pdpy; t_rmc = (void *)mc;
                }
            }
        }
    }

    /* The window frame is in framebuffer zero. Preserve both bindings across submission. */
    int saved_rfb = -1, saved_dfb = -1;
    {
        typedef void (*BF)(unsigned, unsigned);
        typedef void (*GI)(unsigned, int *);
        BF bf = (BF)GLP("glBindFramebuffer");
        GI gi = (GI)GLP("glGetIntegerv");
        if (bf && gi) {
            gi(0x8CAA /*GL_READ_FRAMEBUFFER_BINDING*/, &saved_rfb);
            gi(0x8CA6 /*GL_DRAW_FRAMEBUFFER_BINDING*/, &saved_dfb);
            if (saved_rfb != 0) bf(0x8CA8 /*GL_READ_FRAMEBUFFER*/, 0);
            if (saved_dfb != 0) bf(0x8CA9 /*GL_DRAW_FRAMEBUFFER*/, 0);
        } else {
            saved_rfb = saved_dfb = -1;
        }
    }
    {
        int confirmed_empty=0;
        /* Try the shared layer first, then the frame transport. A confirmed empty input
         * can supply zeros to recovery without reading the pbuffer. */
        direct=layer_input_submit(e,w,h,&confirmed_empty);
        e->previous_shared=direct;
        if(confirmed_empty) {
            zero_input = d_bind == 1 && quickstep_read_is_tight(w);
        } else if(!direct) {
            direct=frame_submit(e,w,h,glReadPixels_);
        }
        if(direct) goto frame_restore_fbo;
        sbs = acquire_scratch(e->win, w, h);
        if (!sbs) {
            scratch_failed = 1;
            goto frame_restore_fbo;
        }
        scratch = sbs->b[sbs->cur];
        if (zero_input)
            memset(scratch,0,need);
        else
            glReadPixels_(0, 0, w, h, 0x1908 /*GL_RGBA*/, 0x1401 /*GL_UNSIGNED_BYTE*/, scratch);
    }
frame_restore_fbo:
    {
        typedef void (*BF)(unsigned, unsigned);
        BF bf = (BF)GLP("glBindFramebuffer");
        if (bf && saved_rfb >= 0) {
            if (saved_rfb != 0) bf(0x8CA8, (unsigned)saved_rfb);
            if (saved_dfb != 0) bf(0x8CA9, (unsigned)saved_dfb);
        }
    }

    if (direct || scratch_failed) goto frame_restore_context;
    /* Use the saved frame for an empty readback unless this input permits a transparent
     * clear. */
    if (!allow_clear) {
        size_t i = 0;
        while (i < need && !scratch[i]) i += 101;
        if (i >= need) {
            if (e->last && e->last_sz == need) {
                memcpy(scratch, e->last, need);
            }
        } else {
            if (!e->last || e->last_sz != need) {
                free(e->last);
                e->last = (unsigned char *)malloc(need);
                e->last_sz = e->last ? need : 0;
            }
            if (e->last) memcpy(e->last, scratch, need);
        }
    }

frame_restore_context:
    if (t_rneed && t_rmc) {
        typedef EGLBoolean (*MC)(EGLDisplay, EGLSurface, EGLSurface, EGLContext);
        if (t_rsurf != EGL_NO_SURFACE) {
            ((MC)t_rmc)(t_rdpy, t_rsurf, t_rsurf, t_rctx);
        }
        t_rneed = 0;
    }

    if (direct || scratch_failed) goto present_done;
    
    {
        unsigned *px = (unsigned *)scratch;
        size_t an = need / 4;
        for (size_t i = 0; i < an; i++) {
            unsigned v = px[i];
            if ((v & 0xFFFFFF) && (v >> 24) == 0) { px[i] = v | 0xFF000000u; }
        }
    }

    if (g_target_bits && g_target_w >= w && g_target_h >= h && g_target_stride > 0 &&
        (size_t)g_target_stride >= (size_t)w*4 && (uint64_t)g_target_stride*h <= PTRDIFF_MAX) {
        blit_flip(scratch, w, h, (unsigned char *)g_target_bits, g_target_stride);
    }

    /* The ANGLE presenter switches contexts to draw the captured pixels into the window. */
    if (e->win && ab_enabled()) {
        typedef EGLContext (*GC)(void);
        typedef EGLBoolean (*MC)(EGLDisplay, EGLSurface, EGLSurface, EGLContext);
        GC gc = GLE("eglGetCurrentContext", GC);
        MC mc = GLE("eglMakeCurrent", MC);
        EGLContext ours = gc ? gc() : EGL_NO_CONTEXT;
        if (!e->ab) {
            e->ab = ab_view_create((void *)e->win, w, h);
        }
        int bok = e->ab ? ab_view_frame(e->ab, scratch, w, h) : 0;
        if (mc) mc(dpy, e->egl_surf, e->egl_surf, ours);
        if (bok) {
            return EGL_TRUE;
        }
    }


    if (e->win && p_ANativeWindow_lock && p_ANativeWindow_unlockAndPost) {
        ANativeWindow_Buffer buf;
        memset(&buf, 0, sizeof buf);
        int lrc = p_ANativeWindow_lock(e->win, &buf, NULL);
        if (lrc != 0) {
            /* Retry the CPU lock after requesting a CPU producer connection. */
            typedef int (*pfn_perform_t)(void *, int, ...);
            static pfn_perform_t p_perform;
            if (!p_perform) {
                void *hl = dlopen("libandroid.so", RTLD_NOW);
                p_perform = hl ? (pfn_perform_t)dlsym(hl, "ANativeWindow_perform") : NULL;
                if (!p_perform) {
                    pfn_perform_t pf0 = *(pfn_perform_t *)((char *)e->win + 0x38);
                    p_perform = pf0;
                }
            }
            if (p_perform) {
                int c1 = p_perform(e->win, 1, 1);   /* CONNECT, API_CPU */
                if (c1 == 0) lrc = p_ANativeWindow_lock(e->win, &buf, NULL);
            }
        }
        if (lrc == 0) {
            int cw = buf.width < w ? buf.width : w;
            int ch = buf.height < h ? buf.height : h;
            unsigned char *bits = (unsigned char *)buf.bits;
            size_t locked_bytes;
            int sane = bits && (buf.format==WINDOW_FORMAT_RGBA_8888 || buf.format==WINDOW_FORMAT_RGBX_8888) &&
                       rgba8_plane_bytes(buf.width,buf.height,buf.stride,&locked_bytes);
            if (sane) {
                int skip_empty = 0;
                {
                    if (!allow_clear) {
                        size_t nzp = 0;
                        for (size_t i = 0; i < need; i += 97) if (scratch[i]) { nzp = 1; break; }
                        if (!nzp) {
                            /* Reuse the other scratch slot when the sampled frame is
                             * empty. */
                            int other = sbs->cur ^ 1;
                            if (sbs->ok[other] && sbs->bw[other] == w && sbs->bh[other] == h) {
                                scratch = sbs->b[other];
                            } else if (sbs->ok[other] && sbs->bw[other] > 0 && sbs->bh[other] > 0) {
                                /* On resize, copy the overlap using each image's own row
                                 * stride. */
                                int ow = sbs->bw[other], oh = sbs->bh[other];
                                if (!rgba8_copy_flip(bits,cw,ch,buf.stride,sbs->b[other],ow,oh,sbs->sz))
                                    scratch_failed=1;
                                skip_empty = 1;
                            } else {
                                skip_empty = 1;
                            }
                        } else {
                            /* Keep this slot as history and read the next frame into its
                             * sibling. */
                            sbs->ok[sbs->cur] = 1;
                            sbs->bw[sbs->cur] = w;
                            sbs->bh[sbs->cur] = h;
                            sbs->cur ^= 1;
                        }
                    }
                }
                if (!skip_empty && !rgba8_copy_flip(bits,cw,ch,buf.stride,scratch,w,h,sbs->sz))
                    scratch_failed=1;
            } else scratch_failed=1;
            if (p_ANativeWindow_unlockAndPost(e->win)) scratch_failed=1;
        }
    }

present_done:
    
    if (d_bind == 1 && dpy) {
        
        typedef EGLBoolean (*MCF)(EGLDisplay, EGLSurface, EGLSurface, EGLContext);
        MCF mcf = GLE("eglMakeCurrent", MCF);
        if (!prev_ctx || !prev_surf) {
            if (mcf) mcf(dpy, NULL, NULL, NULL);
        } else {
            if (mcf) mcf(dpy, prev_surf, prev_surf, prev_ctx);
        }
        d_bind = 0;
    }
    (void)dpy;
    return scratch_failed ? EGL_FALSE : EGL_TRUE;
}


__attribute__((visibility("default")))
void egl_shim_set_target(void *bits, int stride, int w, int h) {
    g_target_bits = bits; g_target_stride = stride; g_target_w = w; g_target_h = h;
}

/* ---------------- display ---------------- */

EGLDisplay eglGetDisplay(EGLNativeDisplayType dpy) {
    if (shim_use_angle()) {
        typedef EGLDisplay (*F)(EGLNativeDisplayType);
        F a = (F)angle_sym("eglGetDisplay");
        EGLDisplay d = a ? a(dpy) : EGL_NO_DISPLAY;
        return d;
    }
    (void)dpy;
    if (shim_is_zygote()) return EGL_NO_DISPLAY;
    return (EGLDisplay)glibc_ldr_display();
}

/* Android delegates ANativeWindow ownership when selecting the system ANGLE ABI. */
static EGLDisplay android_angle_display;
static _Thread_local EGLint window_error;
extern int shim_connect_window(ANativeWindow *, int, int);
extern void shim_disconnect_window(ANativeWindow *);

EGLDisplay eglGetPlatformDisplay(EGLenum platform, void *native, const EGLAttrib *attribs) {
    if (shim_use_angle()) {
        typedef EGLDisplay (*F)(EGLenum, void *, const EGLAttrib *);
        F a = (F)angle_sym("eglGetPlatformDisplay");
        EGLDisplay d = a ? a(platform, native, attribs) : EGL_NO_DISPLAY;
        return d;
    }
    (void)platform; (void)native; (void)attribs;
    if (shim_is_zygote()) return EGL_NO_DISPLAY;
    EGLDisplay display = (EGLDisplay)glibc_ldr_display();
    if (display && platform == 0x3202 /* EGL_PLATFORM_ANGLE_ANGLE */)
        __atomic_store_n(&android_angle_display, display, __ATOMIC_RELEASE);
    return display;
}

EGLBoolean eglInitialize(EGLDisplay dpy, EGLint *major, EGLint *minor) {
    typedef EGLBoolean (*F)(EGLDisplay, EGLint *, EGLint *);

    F f = GLE("eglInitialize", F);
    EGLBoolean r = f ? f(dpy, major, minor) : EGL_FALSE;
    if (r && shim_use_angle()) g_angle_ready = 1;
    return r;
}

extern EGLBoolean egl_img_terminate(EGLDisplay,EGLBoolean (*)(EGLDisplay));
extern EGLBoolean egl_img_destroy_context(EGLDisplay,EGLContext,EGLBoolean (*)(EGLDisplay,EGLContext));
EGLBoolean eglTerminate(EGLDisplay dpy) {
    typedef EGLBoolean (*F)(EGLDisplay);
    F f = GLE("eglTerminate", F);
    EGLBoolean r = f ? egl_img_terminate(dpy,f) : EGL_FALSE;
    return r;
}

const char *eglQueryString(EGLDisplay dpy, EGLint name) {
    typedef const char *(*F)(EGLDisplay, EGLint);
    if (shim_use_angle()) {
        if (!g_angle_ready) return NULL;
        F a = (F)angle_sym("eglQueryString");
        return a ? a(dpy, name) : NULL;
    }
    F f = GLE("eglQueryString", F);
    const char *base = f ? f(dpy, name) : NULL;
    if (name != 0x3055 /* EGL_EXTENSIONS */ || !dpy) return base;

    /* Combine Mesa's extensions with the Android native-buffer image support implemented
     * here. */
    static char merged[4096];
    static const char *cached_base;
    static int cached;
    if (!cached || cached_base != base) {
        const char *extra =
            "EGL_ANDROID_image_native_buffer "
            "EGL_KHR_image_base EGL_KHR_image EGL_ANDROID_get_native_client_buffer";
        if (base && *base) snprintf(merged, sizeof merged, "%s %s", base, extra);
        else               snprintf(merged, sizeof merged, "%s", extra);
        cached_base = base;
        cached = 1;
    }
    return merged;
}

EGLint eglGetError(void) {
    if (window_error) {
        EGLint error = window_error;
        window_error = 0;
        return error;
    }
    typedef EGLint (*F)(void);
    if (shim_use_angle() && !g_angle_ready) return 0x3000 /* EGL_SUCCESS */;
    F f = GLE("eglGetError", F);
    EGLint e = f ? f() : EGL_NOT_INITIALIZED;
    return e;
}

EGLBoolean eglBindAPI(EGLenum api) {
    typedef EGLBoolean (*F)(EGLenum);
    F f = GLE("eglBindAPI", F);
    return f ? f(api) : EGL_FALSE;
}

EGLenum eglQueryAPI(void) {
    typedef EGLenum (*F)(void);
    F f = GLE("eglQueryAPI", F);
    return f ? f() : EGL_OPENGL_ES_API;
}

/* ---------------- config ---------------- */

/* Android clients request window configs; Mesa allocates pbuffers for those windows.
 * Translate the surface type in both directions. */
#define SHIM_EGL_WINDOW   0x0004
#define SHIM_EGL_PIXMAP   0x0002
#define SHIM_EGL_PBUFFER  0x0001
#define SHIM_EGL_SURFTYPE 0x3033
#define SHIM_EGL_NONE     0x3038

EGLBoolean eglChooseConfig(EGLDisplay dpy, const EGLint *attribs,
                           EGLConfig *configs, EGLint n, EGLint *num) {
    typedef EGLBoolean (*F)(EGLDisplay, const EGLint *, EGLConfig *, EGLint, EGLint *);
    if (shim_use_angle()) {
        if (!g_angle_ready) return EGL_FALSE;
        F a = (F)angle_sym("eglChooseConfig");
        return a ? a(dpy, attribs, configs, n, num) : EGL_FALSE;
    }
    F f = GLE("eglChooseConfig", F);
    if (!f) return EGL_FALSE;
    EGLint fixed[128];
    int k = 0, saw = 0;
    if (attribs) {
        for (const EGLint *p = attribs; p[0] != SHIM_EGL_NONE && k < 124; p += 2) {
            if (p[0] == SHIM_EGL_SURFTYPE) {
                fixed[k++] = SHIM_EGL_SURFTYPE;
                fixed[k++] = (p[1] & ~(SHIM_EGL_WINDOW | SHIM_EGL_PIXMAP)) | SHIM_EGL_PBUFFER;
                saw = 1;
            } else {
                fixed[k++] = p[0]; fixed[k++] = p[1];
            }
        }
    }
    if (!saw) { fixed[k++] = SHIM_EGL_SURFTYPE; fixed[k++] = SHIM_EGL_PBUFFER; }
    fixed[k++] = SHIM_EGL_NONE;
    EGLBoolean r = f(dpy, fixed, configs, n, num);
    return r;
}

EGLBoolean eglGetConfigs(EGLDisplay dpy, EGLConfig *configs, EGLint n, EGLint *num) {
    typedef EGLBoolean (*F)(EGLDisplay, EGLConfig *, EGLint, EGLint *);
    F f = GLE("eglGetConfigs", F);
    EGLBoolean r = f ? f(dpy, configs, n, num) : EGL_FALSE;
    return r;
}

/* Android interprets the native visual ID as a HAL pixel format. */
#define SHIM_EGL_NATIVE_VISUAL_ID 0x302E
#define SHIM_EGL_ALPHA_SIZE       0x3021

EGLBoolean eglGetConfigAttrib(EGLDisplay dpy, EGLConfig cfg, EGLint attr, EGLint *val) {
    typedef EGLBoolean (*F)(EGLDisplay, EGLConfig, EGLint, EGLint *);
    if (shim_use_angle()) {
        if (!g_angle_ready) return EGL_FALSE;
        F a = (F)angle_sym("eglGetConfigAttrib");
        return a ? a(dpy, cfg, attr, val) : EGL_FALSE;
    }
    F f = GLE("eglGetConfigAttrib", F);
    if (!f) return EGL_FALSE;
    EGLBoolean r = f(dpy, cfg, attr, val);
    if (r && val && attr == SHIM_EGL_SURFTYPE) *val |= SHIM_EGL_WINDOW;
    if (r && val && attr == SHIM_EGL_NATIVE_VISUAL_ID) {
        EGLint alpha = 0;
        if (f(dpy, cfg, SHIM_EGL_ALPHA_SIZE, &alpha) && alpha > 0) {
            *val = 1;   /* HAL_PIXEL_FORMAT_RGBA_8888 */
        } else {
            *val = 2;   /* HAL_PIXEL_FORMAT_RGBX_8888 */
        }
    }
    return r;
}

/* ---------------- context ---------------- */

EGLContext eglCreateContext(EGLDisplay dpy, EGLConfig cfg, EGLContext share, const EGLint *attribs) {
    typedef EGLContext (*F)(EGLDisplay, EGLConfig, EGLContext, const EGLint *);
    F f = GLE("eglCreateContext", F);
    EGLContext c = f ? f(dpy, cfg, share, attribs) : EGL_NO_CONTEXT;
    return c;
}

EGLBoolean eglDestroyContext(EGLDisplay dpy, EGLContext ctx) {
    typedef EGLBoolean (*F)(EGLDisplay, EGLContext);
    F f = GLE("eglDestroyContext", F);
    EGLBoolean r = f ? egl_img_destroy_context(dpy,ctx,f) : EGL_FALSE;
    return r;
}

/* Track the binding observed at the shim entry points for GLES capture and swap. */
static __thread EGLSurface g_tls_draw_surf;
static __thread EGLContext g_tls_ctx;

__attribute__((visibility("default")))
void *egl_shim_thread_draw(void) { return (void *)g_tls_draw_surf; }

__attribute__((visibility("default")))
void *egl_shim_thread_ctx(void) { return (void *)g_tls_ctx; }

EGLBoolean eglMakeCurrent(EGLDisplay dpy, EGLSurface draw, EGLSurface read, EGLContext ctx) {
    typedef EGLBoolean (*F)(EGLDisplay, EGLSurface, EGLSurface, EGLContext);
    F f = GLE("eglMakeCurrent", F);
    EGLBoolean r = f ? f(dpy, draw, read, ctx) : EGL_FALSE;
    if (r) { g_tls_draw_surf = draw; g_tls_ctx = ctx; }
    return r;
}

EGLBoolean eglReleaseThread(void) {
    typedef EGLBoolean (*F)(void);
    F f = GLE("eglReleaseThread", F);
    EGLBoolean r = f ? f() : EGL_TRUE;
    return r;
}

EGLContext eglGetCurrentContext(void) {
    typedef EGLContext (*F)(void);
    F f = GLE("eglGetCurrentContext", F);
    EGLContext c = f ? f() : EGL_NO_CONTEXT;
    return c;
}

EGLSurface eglGetCurrentSurface(EGLint readdraw) {
    typedef EGLSurface (*F)(EGLint);
    F f = GLE("eglGetCurrentSurface", F);
    return f ? f(readdraw) : EGL_NO_SURFACE;
}

EGLDisplay eglGetCurrentDisplay(void) {
    typedef EGLDisplay (*F)(void);
    F f = GLE("eglGetCurrentDisplay", F);
    return f ? f() : EGL_NO_DISPLAY;
}

/* Capture the default framebuffer while it still belongs to the application. Presentation
 * can use the saved pixels after the caller changes surfaces. */
void egl_shim_capture_frame(EGLSurface surf) {
    shim_surf_t *e = surf_find(surf);
    if (!e || !e->is_window || e->w <= 0 || e->h <= 0) {
        return;
    }
    typedef void (*GI)(unsigned, int *);
    typedef void (*RP)(int, int, int, int, unsigned, unsigned, void *);
    GI gi = (GI)GLP("glGetIntegerv");
    RP rp = (RP)GLP("glReadPixels");
    if (!rp) return;
    int fb = 0;
    if (gi) gi(0x8CA6 /*GL_FRAMEBUFFER_BINDING*/, &fb);
    /* Application FBOs hold intermediate render targets; the window frame comes from
     * framebuffer zero. */
    if (fb != 0) return;
    /* A sampled application layer at the current size can present a transparent
     * clear directly. After a shared submission, its next swap needs no CPU history. */
    if (e->previous_shared && e->layer_input_gpu && e->application_app_sampled &&
        e->layer_input_w == e->w && e->layer_input_h == e->h) {
        return;
    }
    size_t need;
    if (!rgba8_plane_bytes(e->w,e->h,e->w,&need)) return;
    if (!e->last || e->last_sz != need) {
        free(e->last);
        e->last = (unsigned char *)malloc(need);
        e->last_sz = e->last ? need : 0;
    }
    if (!e->last) return;
    {
        typedef void (*PS)(unsigned, int);
        typedef void (*GF2)(void);
        static PS ps;
        static GF2 gf;
        if (!ps) ps = (PS)GLP("glPixelStorei");
        if (!gf) gf = (GF2)GLP("glFinish");
        if (ps) { ps(0x0D05, 4); ps(0x0D02, 0); ps(0x0D03, 0); ps(0x0D04, 0); }
        if (gf) gf();
    }
    rp(0, 0, e->w, e->h, 0x1908, 0x1401, e->last);
}

/* ---------------- surface ---------------- */

EGLSurface eglCreatePbufferSurface(EGLDisplay dpy, EGLConfig cfg, const EGLint *attribs) {
    typedef EGLSurface (*F)(EGLDisplay, EGLConfig, const EGLint *);
    F f = GLE("eglCreatePbufferSurface", F);
    if (!f) return EGL_NO_SURFACE;
    EGLSurface s = f(dpy, cfg, attribs);
    if (s == EGL_NO_SURFACE) { __android_log_print(ANDROID_LOG_WARN, "d3d12shim", "eglCreatePbufferSurface -> FAIL"); return s; }
    EGLint w = 0, h = 0;
    for (const EGLint *a = attribs; a && a[0] != EGL_NONE; a += 2) {
        if (a[0] == EGL_WIDTH) w = a[1];
        if (a[0] == EGL_HEIGHT) h = a[1];
    }
    surf_add(s, w, h, 0, NULL);
    return s;
}

EGLSurface eglCreateWindowSurface(EGLDisplay dpy, EGLConfig cfg, EGLNativeWindowType win, const EGLint *attribs) {
    if (shim_use_angle()) {
        typedef EGLSurface (*F)(EGLDisplay, EGLConfig, EGLNativeWindowType, const EGLint *);
        F a = (F)angle_sym("eglCreateWindowSurface");
        EGLSurface s = a ? a(dpy, cfg, win, attribs) : EGL_NO_SURFACE;
        return s;
    }
    (void)attribs;
    probe_android();
    EGLint w = win && p_ANativeWindow_getWidth ? p_ANativeWindow_getWidth((ANativeWindow *)win) : 0;
    EGLint h = win && p_ANativeWindow_getHeight ? p_ANativeWindow_getHeight((ANativeWindow *)win) : 0;
    if (w <= 0 || h <= 0) {
        window_error = EGL_BAD_NATIVE_WINDOW;
        return EGL_NO_SURFACE;
    }

    /* A borrowed window connection can reuse its pbuffer while the window and size match. */
    int owns_connection = win && dpy &&
        dpy == __atomic_load_n(&android_angle_display, __ATOMIC_ACQUIRE);
    if (win && !owns_connection) {
        for (int i = 0; i < g_nsurf; i++) {
            if (g_surf[i].egl_surf && g_surf[i].win == win && g_surf[i].is_window &&
                g_surf[i].w == w && g_surf[i].h == h) {
                return g_surf[i].egl_surf;
            }
        }
    }
    typedef EGLSurface (*F)(EGLDisplay, EGLConfig, const EGLint *);
    F f = GLE("eglCreatePbufferSurface", F);
    if (!f) {
        __android_log_print(ANDROID_LOG_WARN, "d3d12shim", "WINSURF FAIL: eglCreatePbufferSurface 符号缺失 win=%p", (void *)win);
        return EGL_NO_SURFACE;
    }
    const EGLint pattr[] = { EGL_WIDTH, w, EGL_HEIGHT, h, EGL_NONE };
    EGLSurface s = f(dpy, cfg, pattr);
    if (s == EGL_NO_SURFACE) return s;
    {   shim_surf_t *se = surf_add(s, w, h, 1, (ANativeWindow *)win);
        if (owns_connection) {
            EGLint format, color = EGL_GL_COLORSPACE_LINEAR_KHR;
            for (const EGLint *a = attribs; a && a[0] != EGL_NONE; a += 2)
                if (a[0] == EGL_GL_COLORSPACE_KHR) color = a[1];
            if (!se || !eglGetConfigAttrib(dpy, cfg, EGL_NATIVE_VISUAL_ID, &format) ||
                shim_connect_window((ANativeWindow *)win, format, color)) {
                if (se) surf_del(s);
                typedef EGLBoolean (*Destroy)(EGLDisplay, EGLSurface);
                Destroy destroy = GLE("eglDestroySurface", Destroy);
                if (destroy) destroy(dpy, s);
                window_error = EGL_BAD_ALLOC;
                return EGL_NO_SURFACE;
            }
            se->owns_window_connection = 1;
        }
        if (se) { se->dpy = dpy; se->cfg = cfg; }
        else {
            __android_log_print(ANDROID_LOG_WARN, "d3d12shim", "WINSURF surf_add 失败（表满）surf=%p nsurf=%d", (void *)s, g_nsurf);
        }
    }
    return s;
}

EGLBoolean eglDestroySurface(EGLDisplay dpy, EGLSurface surf) {
    {   shim_surf_t *e = surf_find(surf);
        if (e && e->ab) { ab_view_destroy(e->ab); e->ab = NULL; }
        if (e && e->owns_window_connection) shim_disconnect_window(e->win);
    }
    surf_del(surf);
    typedef EGLBoolean (*F)(EGLDisplay, EGLSurface);
    F f = GLE("eglDestroySurface", F);
    return f ? f(dpy, surf) : EGL_FALSE;
}

EGLBoolean eglQuerySurface(EGLDisplay dpy, EGLSurface surf, EGLint attr, EGLint *val) {
    shim_surf_t *e = surf_find(surf);
    if (e) {
        if (attr == EGL_WIDTH) { *val = e->w; return EGL_TRUE; }
        if (attr == EGL_HEIGHT) { *val = e->h; return EGL_TRUE; }
    }
    typedef EGLBoolean (*F)(EGLDisplay, EGLSurface, EGLint, EGLint *);
    F f = GLE("eglQuerySurface", F);
    return f ? f(dpy, surf, attr, val) : EGL_FALSE;
}

EGLBoolean eglSwapBuffers(EGLDisplay dpy, EGLSurface surf) {
    if (shim_use_angle()) {
        typedef EGLBoolean (*F)(EGLDisplay, EGLSurface);
        F a = (F)angle_sym("eglSwapBuffers");
        return a ? a(dpy, surf) : EGL_FALSE;
    }
    /* Flush image-backed render targets before handing the window frame to its consumer. */
    egl_img_flush_all();
    shim_surf_t *e = surf_find(surf);
    if (e) return present(dpy, e);
    typedef EGLBoolean (*F)(EGLDisplay, EGLSurface);
    F f = GLE("eglSwapBuffers", F);
    EGLBoolean r = f ? f(dpy, surf) : EGL_TRUE;
    return r;
}

EGLBoolean eglSwapInterval(EGLDisplay dpy, EGLint interval) {
    typedef EGLBoolean (*F)(EGLDisplay, EGLint);
    F f = GLE("eglSwapInterval", F);
    return f ? f(dpy, interval) : EGL_TRUE;
}

/* ---------------- proc ---------------- */

EGLImageKHR eglCreateImageKHR(EGLDisplay, EGLContext, EGLenum, EGLClientBuffer, const EGLint *);
EGLImage eglCreateImage(EGLDisplay, EGLContext, EGLenum, EGLClientBuffer, const EGLAttrib *);
EGLBoolean eglDestroyImageKHR(EGLDisplay, EGLImageKHR);
EGLBoolean eglDestroyImage(EGLDisplay, EGLImage);
uintptr_t shim_fwd_eglGetNativeClientBufferANDROID(uintptr_t, uintptr_t, uintptr_t, uintptr_t,
                                                   uintptr_t, uintptr_t, uintptr_t, uintptr_t);

/* Android image handles are interpreted by the shim. */
static void shim_image_target_texture2d(unsigned target, void *img) {
    int ours = egl_img_target_texture(target, img);
    if (ours) return;
    typedef void (*F)(unsigned, void *);
    static F f;
    if (!f) f = (F)GLP("glEGLImageTargetTexture2DOES");
    if (f) f(target, img);
}

__eglMustCastToProperFunctionPointerType eglGetProcAddress(const char *name) {
    if (ab_is_busy()) {
        void *p = ab_angle_gles_proc(name);
        if (p) return (__eglMustCastToProperFunctionPointerType)p;
        return NULL;
    }
    if (shim_use_angle()) {
        /* During loader discovery, resolve exports directly from the ANGLE libraries; EGL
         * initialization sets up their dispatch table later. */
        if (name) {
            if (g_angle_gles2) {
                void *p = dlsym(g_angle_gles2, name);
                if (p) return (__eglMustCastToProperFunctionPointerType)p;
            }
            if (g_angle_gles1) {
                void *p = dlsym(g_angle_gles1, name);
                if (p) return (__eglMustCastToProperFunctionPointerType)p;
            }
            if (!strncmp(name, "egl", 3)) {
                void *p = angle_sym(name);
                if (p) return (__eglMustCastToProperFunctionPointerType)p;
            }
        }
        return NULL;
    }
    if (name && !strcmp(name, "eglTerminate"))
        return (__eglMustCastToProperFunctionPointerType)eglTerminate;
    if (name && !strcmp(name, "eglDestroyContext"))
        return (__eglMustCastToProperFunctionPointerType)eglDestroyContext;
    if (name && !strcmp(name, "glEGLImageTargetTexture2DOES"))
        return (__eglMustCastToProperFunctionPointerType)shim_image_target_texture2d;
    /* Return the handlers that translate Android buffer handles into Mesa textures. */
    if (name && !strcmp(name, "eglCreateImageKHR"))
        return (__eglMustCastToProperFunctionPointerType)eglCreateImageKHR;
    if (name && !strcmp(name, "eglCreateImage"))
        return (__eglMustCastToProperFunctionPointerType)eglCreateImage;
    if (name && !strcmp(name, "eglDestroyImageKHR"))
        return (__eglMustCastToProperFunctionPointerType)eglDestroyImageKHR;
    if (name && !strcmp(name, "eglDestroyImage"))
        return (__eglMustCastToProperFunctionPointerType)eglDestroyImage;
    if (name && !strcmp(name, "eglGetNativeClientBufferANDROID"))
        return (__eglMustCastToProperFunctionPointerType)shim_fwd_eglGetNativeClientBufferANDROID;
    /* Runtime lookups and linked calls use the same window, swap and context bookkeeping. */
    if (name && (!strcmp(name, "eglSwapBuffers") ||
                 !strcmp(name, "eglSwapBuffersWithDamageKHR")))
        return (__eglMustCastToProperFunctionPointerType)eglSwapBuffers;
    if (name && !strcmp(name, "eglMakeCurrent"))
        return (__eglMustCastToProperFunctionPointerType)eglMakeCurrent;
    if (name && !strcmp(name, "eglGetCurrentSurface"))
        return (__eglMustCastToProperFunctionPointerType)eglGetCurrentSurface;
    if (name && !strcmp(name, "eglGetCurrentContext"))
        return (__eglMustCastToProperFunctionPointerType)eglGetCurrentContext;
    if (name && !strcmp(name, "eglGetCurrentDisplay"))
        return (__eglMustCastToProperFunctionPointerType)eglGetCurrentDisplay;
    typedef __eglMustCastToProperFunctionPointerType (*F)(const char *);
    F f = GLE("eglGetProcAddress", F);
    void *p = f ? (void *)f(name) : NULL;
    if (!p) p = P(name);
    return (__eglMustCastToProperFunctionPointerType)p;
}


EGLImageKHR eglCreateImageKHR(EGLDisplay dpy, EGLContext ctx, EGLenum target,
                              EGLClientBuffer buffer, const EGLint *attribs) {
    if (shim_use_angle()) {
        typedef EGLImageKHR (*F)(EGLDisplay, EGLContext, EGLenum, EGLClientBuffer, const EGLint *);
        F a = (F)angle_sym("eglCreateImageKHR");
        return a ? a(dpy, ctx, target, buffer, attribs) : EGL_NO_IMAGE_KHR;
    }
    void *im = egl_img_create((unsigned)target, (void *)buffer, attribs);
    if (im) return (EGLImageKHR)im;
    typedef EGLImageKHR (*F)(EGLDisplay, EGLContext, EGLenum, EGLClientBuffer, const EGLint *);
    F f = (F)GLP("eglCreateImageKHR");
    EGLImageKHR r = f ? f(dpy, ctx, target, buffer, attribs) : EGL_NO_IMAGE_KHR;
    return r;
}

EGLBoolean eglDestroyImageKHR(EGLDisplay dpy, EGLImageKHR image) {
    if (egl_img_destroy((void *)image)) return EGL_TRUE;
    typedef EGLBoolean (*F)(EGLDisplay, EGLImageKHR);
    F f = (F)GLP("eglDestroyImageKHR");
    return f ? f(dpy, image) : EGL_TRUE;
}

EGLImage eglCreateImage(EGLDisplay dpy, EGLContext ctx, EGLenum target,
                        EGLClientBuffer buffer, const EGLAttrib *attribs) {
    if (shim_use_angle()) {
        typedef EGLImage (*F)(EGLDisplay, EGLContext, EGLenum, EGLClientBuffer, const EGLAttrib *);
        F a = (F)angle_sym("eglCreateImage");
        return a ? a(dpy, ctx, target, buffer, attribs) : (EGLImage)0;
    }
    void *im = egl_img_create((unsigned)target, (void *)buffer, attribs);
    if (im) return (EGLImage)im;
    typedef EGLImage (*F)(EGLDisplay, EGLContext, EGLenum, EGLClientBuffer, const EGLAttrib *);
    F f = GLE("eglCreateImage", F);
    return f ? f(dpy, ctx, target, buffer, attribs) : (EGLImage)0;
}

EGLBoolean eglDestroyImage(EGLDisplay dpy, EGLImage image) {
    if (egl_img_destroy((void *)image)) return EGL_TRUE;
    typedef EGLBoolean (*F)(EGLDisplay, EGLImage);
    F f = GLE("eglDestroyImage", F);
    return f ? f(dpy, image) : EGL_TRUE;
}


EGLSurface eglCreatePlatformWindowSurface(EGLDisplay dpy, EGLConfig cfg, void *native_window,
                                          const EGLAttrib *attribs) {
    if (shim_use_angle()) {
        typedef EGLSurface (*F)(EGLDisplay, EGLConfig, void *, const EGLAttrib *);
        F a = (F)angle_sym("eglCreatePlatformWindowSurface");
        return a ? a(dpy, cfg, native_window, attribs) : EGL_NO_SURFACE;
    }
    EGLint color[] = { EGL_GL_COLORSPACE_KHR, EGL_GL_COLORSPACE_LINEAR_KHR, EGL_NONE };
    for (const EGLAttrib *a = attribs; a && a[0] != EGL_NONE; a += 2)
        if (a[0] == EGL_GL_COLORSPACE_KHR) color[1] = (EGLint)a[1];
    return eglCreateWindowSurface(dpy, cfg, (EGLNativeWindowType)native_window, color);
}

EGLSurface eglCreatePlatformWindowSurfaceEXT(EGLDisplay dpy, EGLConfig cfg, void *native_window,
                                             const EGLint *attribs) {
    if (shim_use_angle()) {
        typedef EGLSurface (*F)(EGLDisplay, EGLConfig, void *, const EGLint *);
        F a = (F)angle_sym("eglCreatePlatformWindowSurfaceEXT");
        return a ? a(dpy, cfg, native_window, attribs) : EGL_NO_SURFACE;
    }
    return eglCreateWindowSurface(dpy, cfg, (EGLNativeWindowType)native_window, attribs);
}

EGLBoolean eglSwapBuffersWithDamageKHR(EGLDisplay dpy, EGLSurface surf,
                                       const EGLint *rects, EGLint n_rects) {
    if (shim_use_angle()) {
        typedef EGLBoolean (*F)(EGLDisplay, EGLSurface, const EGLint *, EGLint);
        F a = (F)angle_sym("eglSwapBuffersWithDamageKHR");
        if (a) return a(dpy, surf, rects, n_rects);
    }
    /* Damage describes the window, not every image in the context. Flush once in swap. */
    (void)rects; (void)n_rects;
    return eglSwapBuffers(dpy, surf);
}

EGLBoolean eglSetDamageRegionKHR(EGLDisplay dpy, EGLSurface surf,
                                 const EGLint *rects, EGLint n_rects) {
    (void)dpy; (void)surf; (void)rects; (void)n_rects;
    return EGL_TRUE;
}

/* Android's EGL loader also resolves core symbols directly from the driver. These aliases
 * expose the forwarding entry points under the EGL names. */

#define SHIM_FWD8(name) \
    __attribute__((visibility("default"))) \
    uintptr_t shim_fwd_##name(uintptr_t a0, uintptr_t a1, uintptr_t a2, uintptr_t a3, \
                              uintptr_t a4, uintptr_t a5, uintptr_t a6, uintptr_t a7) { \
        typedef uintptr_t (*F)(uintptr_t, uintptr_t, uintptr_t, uintptr_t, \
                               uintptr_t, uintptr_t, uintptr_t, uintptr_t); \
        static F f; \
        if (!f) f = (F)P(#name); \
        if (!f) return 0; \
        return f(a0, a1, a2, a3, a4, a5, a6, a7); \
    } \
    __asm__(".globl " #name "\n.set " #name ", shim_fwd_" #name "\n");

/* These extension stubs report the unsupported result expected by the caller. */
#define SHIM_STUB8(name, ret) \
    __attribute__((visibility("default"))) \
    uintptr_t shim_fwd_##name(uintptr_t a0, uintptr_t a1, uintptr_t a2, uintptr_t a3, \
                              uintptr_t a4, uintptr_t a5, uintptr_t a6, uintptr_t a7) { \
        (void)a0; (void)a1; (void)a2; (void)a3; (void)a4; (void)a5; (void)a6; (void)a7; \
        return (ret); \
    } \
    __asm__(".globl " #name "\n.set " #name ", shim_fwd_" #name "\n");

SHIM_FWD8(eglBindTexImage)
SHIM_FWD8(eglClientWaitSync)
EGLint eglClientWaitSyncKHR(EGLDisplay dpy, EGLSyncKHR sync, EGLint flags, EGLTimeKHR timeout) {
    PFNEGLCLIENTWAITSYNCKHRPROC fn = (PFNEGLCLIENTWAITSYNCKHRPROC)GLP("eglClientWaitSyncKHR");
    return fn ? fn(dpy, sync, flags, timeout) : EGL_FALSE;
}
SHIM_FWD8(eglCopyBuffers)
SHIM_FWD8(eglCreatePbufferFromClientBuffer)
SHIM_FWD8(eglCreatePixmapSurface)
SHIM_FWD8(eglCreatePlatformPixmapSurface)
SHIM_FWD8(eglCreatePlatformPixmapSurfaceEXT)
SHIM_FWD8(eglCreateSync)
EGLSyncKHR eglCreateSyncKHR(EGLDisplay dpy, EGLenum type, const EGLint *attribs) {
    PFNEGLCREATESYNCKHRPROC fn = (PFNEGLCREATESYNCKHRPROC)GLP("eglCreateSyncKHR");
    return fn ? fn(dpy, type, attribs) : EGL_NO_SYNC_KHR;
}
SHIM_FWD8(eglDestroySync)
EGLBoolean eglDestroySyncKHR(EGLDisplay dpy, EGLSyncKHR sync) {
    PFNEGLDESTROYSYNCKHRPROC fn = (PFNEGLDESTROYSYNCKHRPROC)GLP("eglDestroySyncKHR");
    return fn ? fn(dpy, sync) : EGL_FALSE;
}
/* Config queries use the Android-aware implementations above. */
SHIM_FWD8(eglGetCurrentContext)
SHIM_FWD8(eglGetCurrentDisplay)
SHIM_FWD8(eglGetCurrentSurface)
SHIM_FWD8(eglGetSyncAttrib)
EGLBoolean eglGetSyncAttribKHR(EGLDisplay dpy, EGLSyncKHR sync, EGLint attribute, EGLint *value) {
    PFNEGLGETSYNCATTRIBKHRPROC fn = (PFNEGLGETSYNCATTRIBKHRPROC)GLP("eglGetSyncAttribKHR");
    return fn ? fn(dpy, sync, attribute, value) : EGL_FALSE;
}
SHIM_FWD8(eglQueryAPI)
SHIM_FWD8(eglQueryContext)
SHIM_FWD8(eglReleaseTexImage)
SHIM_FWD8(eglReleaseThread)
SHIM_FWD8(eglSurfaceAttrib)
SHIM_FWD8(eglSwapInterval)
SHIM_FWD8(eglWaitClient)
SHIM_FWD8(eglWaitGL)
SHIM_FWD8(eglWaitNative)
SHIM_FWD8(eglWaitSync)
EGLint eglWaitSyncKHR(EGLDisplay dpy, EGLSyncKHR sync, EGLint flags) {
    PFNEGLWAITSYNCKHRPROC fn = (PFNEGLWAITSYNCKHRPROC)GLP("eglWaitSyncKHR");
    return fn ? fn(dpy, sync, flags) : EGL_FALSE;
}

SHIM_STUB8(eglCreateNativeClientBufferANDROID, 0)
SHIM_STUB8(eglCreateStreamFromFileDescriptorKHR, 0)
SHIM_STUB8(eglCreateStreamKHR, 0)
SHIM_STUB8(eglCreateStreamProducerSurfaceKHR, 0)
SHIM_STUB8(eglDestroyStreamKHR, 0)
SHIM_STUB8(eglDupNativeFenceFDANDROID, 0xffffffffu)
SHIM_STUB8(eglGetCompositorTimingANDROID, 0)
SHIM_STUB8(eglGetCompositorTimingSupportedANDROID, 0)
SHIM_STUB8(eglGetFrameTimestampSupportedANDROID, 0)
SHIM_STUB8(eglGetFrameTimestampsANDROID, 0)
/* Pass the AHardwareBuffer identity through to the EGL image importer. */
__attribute__((visibility("default")))
uintptr_t shim_fwd_eglGetNativeClientBufferANDROID(uintptr_t a0, uintptr_t a1, uintptr_t a2, uintptr_t a3,
                                                   uintptr_t a4, uintptr_t a5, uintptr_t a6, uintptr_t a7) {
    (void)a1; (void)a2; (void)a3; (void)a4; (void)a5; (void)a6; (void)a7;
    return a0;
}
__asm__(".globl eglGetNativeClientBufferANDROID\n.set eglGetNativeClientBufferANDROID, shim_fwd_eglGetNativeClientBufferANDROID\n");
SHIM_STUB8(eglGetNextFrameIdANDROID, 0)
SHIM_STUB8(eglGetRenderBufferANDROID, 0)
SHIM_STUB8(eglGetStreamFileDescriptorKHR, 0)
SHIM_STUB8(eglGetSystemTimeFrequencyNV, 0)
SHIM_STUB8(eglGetSystemTimeNV, 0)
SHIM_STUB8(eglLockSurfaceKHR, 0)
SHIM_STUB8(eglPresentationTimeANDROID, 0)
SHIM_STUB8(eglQueryStreamKHR, 0)
SHIM_STUB8(eglQueryStreamTimeKHR, 0)
SHIM_STUB8(eglQueryStreamu64KHR, 0)
SHIM_STUB8(eglSetBlobCacheFuncsANDROID, 0)
SHIM_STUB8(eglSetSwapRectangleANDROID, 0)
SHIM_STUB8(eglSignalSyncKHR, 0)
SHIM_STUB8(eglStreamAttribKHR, 0)
SHIM_STUB8(eglStreamConsumerAcquireKHR, 0)
SHIM_STUB8(eglStreamConsumerGLTextureExternalKHR, 0)
SHIM_STUB8(eglStreamConsumerReleaseKHR, 0)
SHIM_STUB8(eglUnlockSurfaceKHR, 0)

int egl_shim_init(void) { return glibc_ldr_init(); }
