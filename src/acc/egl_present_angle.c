/* Present CPU-read Mesa frames through ANGLE. Each window has an EGL surface, an upload
 * texture and a quad that copies the pixels into the Android BufferQueue. */
#define _GNU_SOURCE
#include <dlfcn.h>
#include <stdint.h>
#include <stdlib.h>
#include <stdio.h>
#include <stdarg.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>

#include <android/log.h>
#define BRIDGE_WARN(...) __android_log_print(ANDROID_LOG_WARN, "d3d12shim", __VA_ARGS__)

/* While this thread initializes ANGLE, symbol queries resolve to ANGLE's GLES library.
 * Other threads keep their own dispatch. */
__thread int g_ab_busy = 0;
void ab_set_busy(int v) { g_ab_busy = v; }
int  ab_is_busy(void) { return g_ab_busy; }

typedef void *V;
typedef int32_t I;

static int g_state = -1;
static void *g_egl_h, *g_gles_h;

static V (*e_GetDisplay)(V);
static I (*e_Initialize)(V, I *, I *);
static V (*e_CreateContext)(V, V, V, const I *);
static V (*e_CreateWindowSurface)(V, V, void *, const I *);
static I (*e_MakeCurrent)(V, V, V, V);
static I (*e_SwapBuffers)(V, V);
static I (*e_DestroySurface)(V, V);
static I (*e_DestroyContext)(V, V);
static I (*e_GetError)(void);
static I (*e_GetConfigs)(V, V *, I, I *);
static I (*e_GetConfigAttrib)(V, V, I, I *);
static V (*e_CreatePlatformWindowSurface)(V, V, void *, const int64_t *);
static I (*e_BindAPI)(unsigned);

typedef struct {
    void (*GenTextures)(I, unsigned *);
    void (*BindTexture)(unsigned, unsigned);
    void (*TexImage2D)(unsigned, int, int, int, int, int, unsigned, unsigned, const void *);
    void (*TexSubImage2D)(unsigned, int, int, int, int, int, unsigned, unsigned, const void *);
    void (*TexParameteri)(unsigned, unsigned, int);
    void (*PixelStorei)(unsigned, int);
    void (*Viewport)(int, int, int, int);
    void (*ClearColor)(float, float, float, float);
    void (*Clear)(unsigned);
    unsigned (*CreateShader)(unsigned);
    void (*ShaderSource)(unsigned, int, const char *const *, const int *);
    void (*CompileShader)(unsigned);
    unsigned (*CreateProgram)(void);
    void (*AttachShader)(unsigned, unsigned);
    void (*LinkProgram)(unsigned);
    void (*UseProgram)(unsigned);
    int (*GetAttribLocation)(unsigned, const char *);
    int (*GetUniformLocation)(unsigned, const char *);
    void (*EnableVertexAttribArray)(unsigned);
    void (*VertexAttribPointer)(unsigned, int, unsigned, unsigned char, int, const void *);
    void (*DrawArrays)(unsigned, int, int);
} gl_t;
static gl_t G;

void *ab_angle_gles_proc(const char *n) { return (g_gles_h && n) ? dlsym(g_gles_h, n) : NULL; }

#define LD(sym, name) do { *(void **)(&(sym)) = dlsym(g_gles_h, name); } while (0)

static int load(void) {
    if (g_state >= 0) return g_state;
    g_state = 0;
    if (access("/data/local/tmp/angle_present", R_OK) != 0) return 0;

    /* Load the privately named ANGLE libraries alongside the public shim. */
    g_egl_h = dlopen("libEGL_angle_orig.so", RTLD_NOW | RTLD_LOCAL);
    if (!g_egl_h) g_egl_h = dlopen("/data/local/tmp/angle_orig/libEGL_angle_orig.so", RTLD_NOW | RTLD_LOCAL);
    g_gles_h = dlopen("libgles2ang.so", RTLD_NOW | RTLD_LOCAL);
    if (!g_gles_h) g_gles_h = dlopen("/data/local/tmp/angle_orig/libgles2ang.so", RTLD_NOW | RTLD_LOCAL);
    if (!g_egl_h || !g_gles_h) {
        printf("[bridge] dlopen ANGLE failed: egl=%p gles=%p (%s)\n", g_egl_h, g_gles_h, dlerror());
        return 0;
    }
#define LE(sym, name) do { *(void **)(&(sym)) = dlsym(g_egl_h, name); } while (0)
    LE(e_GetDisplay, "eglGetDisplay");
    LE(e_Initialize, "eglInitialize");
    LE(e_CreateContext, "eglCreateContext");
    LE(e_CreateWindowSurface, "eglCreateWindowSurface");
    LE(e_MakeCurrent, "eglMakeCurrent");
    LE(e_SwapBuffers, "eglSwapBuffers");
    LE(e_DestroySurface, "eglDestroySurface");
    LE(e_DestroyContext, "eglDestroyContext");
    LE(e_GetError, "eglGetError");
    LE(e_GetConfigs, "eglGetConfigs");
    LE(e_GetConfigAttrib, "eglGetConfigAttrib");
    LE(e_CreatePlatformWindowSurface, "eglCreatePlatformWindowSurface");
    LE(e_BindAPI, "eglBindAPI");

    LD(G.GenTextures, "glGenTextures");
    LD(G.BindTexture, "glBindTexture");
    LD(G.TexImage2D, "glTexImage2D");
    LD(G.TexSubImage2D, "glTexSubImage2D");
    LD(G.TexParameteri, "glTexParameteri");
    LD(G.PixelStorei, "glPixelStorei");
    LD(G.Viewport, "glViewport");
    LD(G.ClearColor, "glClearColor");
    LD(G.Clear, "glClear");
    LD(G.CreateShader, "glCreateShader");
    LD(G.ShaderSource, "glShaderSource");
    LD(G.CompileShader, "glCompileShader");
    LD(G.CreateProgram, "glCreateProgram");
    LD(G.AttachShader, "glAttachShader");
    LD(G.LinkProgram, "glLinkProgram");
    LD(G.UseProgram, "glUseProgram");
    LD(G.GetAttribLocation, "glGetAttribLocation");
    LD(G.GetUniformLocation, "glGetUniformLocation");
    LD(G.EnableVertexAttribArray, "glEnableVertexAttribArray");
    LD(G.VertexAttribPointer, "glVertexAttribPointer");
    LD(G.DrawArrays, "glDrawArrays");
#undef LE
#undef LD
    if (!e_GetDisplay || !e_Initialize || !e_GetConfigs || !e_CreateContext ||
        !e_CreateWindowSurface || !e_MakeCurrent || !e_SwapBuffers ||
        !G.GenTextures || !G.DrawArrays || !G.CreateProgram) {
        printf("[bridge] ANGLE 入口不全，禁用\n");
        return 0;
    }
    g_state = 1;
    return 1;
}

int ab_enabled(void) { return load(); }

static void *g_and_h;
static int32_t (*g_winF)(void *);

static void ab_and_load(void) {
    if (g_and_h) return;
    g_and_h = dlopen("libandroid.so", RTLD_NOW);
    if (!g_and_h) { BRIDGE_WARN("bridge: dlopen libandroid.so 失败: %s", dlerror()); return; }
    *(void **)(&g_winF) = dlsym(g_and_h, "ANativeWindow_getFormat");
}


typedef int (*ab_q_fn)(void *, int, int *);
typedef int (*ab_p_fn)(void *, int, ...);

/* Read the native format from the window's query callback. */
static int ab_win_format(void *window) {
    ab_q_fn pq = *(ab_q_fn *)((char *)window + 0x90);
    int v = -1;
    if (pq) { int r = pq(window, 2, &v); if (r != 0) v = -100 - r; }
    else { ab_and_load(); v = g_winF ? g_winF(window) : -1; }
    return v;
}

/* ANGLE uses the native window callbacks during surface creation. Save the original query
 * and perform entries so they can be restored when the bridge releases the window. */
static ab_q_fn g_orig_q;
static ab_p_fn g_orig_p;
static void *g_hooked_win;

static int g_win_w, g_win_h, g_win_fmt = 1;


/* Answer window queries from the geometry and format captured at installation. */
static int ab_hook_query(void *w, int what, int *out) {
    (void)w;
    int v = 0;
    switch (what) {
        case 0:  case 6:  v = g_win_w; break;   /* WIDTH / DEFAULT_WIDTH */
        case 1:  case 7:  v = g_win_h; break;   /* HEIGHT / DEFAULT_HEIGHT */
        case 2:           v = g_win_fmt; break; /* FORMAT */
        case 3:           v = 1; break;         /* MIN_UNDEQUEUED_BUFFERS */
        case 8:           v = 0; break;         /* TRANSFORM_HINT */
        case 9:           v = 1; break;         /* BUFFER_AGE */
        case 21:          v = 0; break;         /* CONSUMER_USAGE_BITS */
        default:          v = 0; break;
    }
    if (out) *out = v;
    return 0;
}

/* Tail-call the original variadic callback so operations forwarded to the window retain
 * their argument registers. */
__attribute__((used)) int ab_do_connect(void *w, int op, int api) {
    (void)op;
    if (g_orig_p) g_orig_p(w, 5 /*NATIVE_WINDOW_API_DISCONNECT*/, api);
    int r = g_orig_p ? g_orig_p(w, 4 /*NATIVE_WINDOW_API_CONNECT*/, api) : -1;
    return r;
}

__attribute__((used)) int ab_stub28(void *w, ...) {
    (void)w;
    return 0;
}
__attribute__((used)) int ab_stub70(void *w, ...) {
    (void)w;
    return 0;
}

__attribute__((naked)) static int ab_hook_perform(void) {
    __asm__ __volatile__(
        "cmpl $4, %esi\n\t"           /* op == NATIVE_WINDOW_API_CONNECT ? */
        "jne 1f\n\t"
        "jmp ab_do_connect\n\t"
        "1:\n\t"
        "leaq g_orig_p(%rip), %rax\n\t"
        "movq (%rax), %rax\n\t"
        "jmp *%rax\n\t"
    );
}

static void ab_hook_install(void *win, int w, int h, int fmt) {
    if (g_hooked_win) return;
    g_win_w = w;
    g_win_h = h;
    g_win_fmt = fmt > 0 ? fmt : 1;
    ab_q_fn *qp = (ab_q_fn *)((char *)win + 0x90);
    ab_p_fn *pp = (ab_p_fn *)((char *)win + 0x98);
    g_orig_q = *qp;
    g_orig_p = *pp;
    if (!g_orig_q || !g_orig_p) {
        BRIDGE_WARN("bridge: 窗口钩子跳过（q=%p p=%p）", (void *)g_orig_q, (void *)g_orig_p);
        return;
    }
    int do_q = 1, do_p = 1;
    if (access("/data/local/tmp/hook_none", F_OK) == 0) { do_q = 0; do_p = 0; }
    else if (access("/data/local/tmp/hook_q_only", F_OK) == 0) { do_p = 0; }
    else if (access("/data/local/tmp/hook_p_only", F_OK) == 0) { do_q = 0; }
    if (do_q) *qp = ab_hook_query;
    if (do_p) *pp = (ab_p_fn)(void *)ab_hook_perform;
    /* Establish the window connection before ANGLE starts creating its EGL surface. */
    if (g_orig_p && (do_q || do_p)) {
        g_orig_p(win, 2 /*NATIVE_WINDOW_DISCONNECT*/, 1 /*API_CPU*/);
        g_orig_p(win, 1 /*NATIVE_WINDOW_CONNECT*/, 1 /*API_CPU*/);
    }
    g_hooked_win = win;
}

static void ab_hook_remove(void) {
    if (!g_hooked_win) return;
    *(ab_q_fn *)((char *)g_hooked_win + 0x90) = g_orig_q;
    *(ab_p_fn *)((char *)g_hooked_win + 0x98) = g_orig_p;
    g_hooked_win = 0;
}


typedef struct {
    V dpy, cfg, ctx, surf;
    int w, h;
    unsigned tex, prog;
    int a_pos, a_uv, u_tex;
    int ready;
    int tex_inited;   /* Storage is allocated on the first frame and updated on subsequent frames. */
} ab_view;

static const char *VS =
    "attribute vec2 a_pos;\n"
    "attribute vec2 a_uv;\n"
    "varying vec2 v_uv;\n"
    "void main() { v_uv = a_uv; gl_Position = vec4(a_pos, 0.0, 1.0); }\n";
static const char *FS =
    "precision mediump float;\n"
    "varying vec2 v_uv;\n"
    "uniform sampler2D u_tex;\n"
    "void main() { gl_FragColor = texture2D(u_tex, v_uv); }\n";

/* The upload and GL viewport share a bottom-left origin, so the quad uses unflipped UVs. */
static const float QUAD[] = {
    -1.0f, -1.0f, 0.0f, 0.0f,
     1.0f, -1.0f, 1.0f, 0.0f,
    -1.0f,  1.0f, 0.0f, 1.0f,
     1.0f,  1.0f, 1.0f, 1.0f,
};

void *ab_view_create(void *window, int w, int h) {
    if (!window || w <= 0 || h <= 0 || !load()) return NULL;
    ab_view *v = (ab_view *)calloc(1, sizeof(ab_view));
    if (!v) { BRIDGE_WARN("bridge: calloc 失败"); return NULL; }
    v->w = w; v->h = h;

    ab_set_busy(1);

    v->dpy = e_GetDisplay((V)0);
    if (!v->dpy) {
        BRIDGE_WARN("bridge: eglGetDisplay(ANGLE) -> null err=0x%x",
                       e_GetError ? (unsigned)e_GetError() : 0u);
        goto fail;
    }
    {
        I ok = e_Initialize(v->dpy, NULL, NULL);
        if (!ok) goto fail;
    }
    if (e_BindAPI) {
        e_BindAPI(0x30A0 /*EGL_OPENGL_ES_API*/);
    }

    /* Test each window-capable ES2 config against the actual native window. */
    {
        V cfgs[128];
        I ncfg = 0;
        int made = 0;
        int winfmt = ab_win_format(window);

        ab_hook_install(window, w, h, winfmt);

        if (!e_GetConfigs || !e_GetConfigs(v->dpy, cfgs, 128, &ncfg)) {
            BRIDGE_WARN("bridge: eglGetConfigs 失败 err=0x%x",
                           e_GetError ? (unsigned)e_GetError() : 0u);
        } else {
            for (I i = 0; i < ncfg && !made; i++) {
                I st = 0, rt = 0;
                if (e_GetConfigAttrib) {
                    e_GetConfigAttrib(v->dpy, cfgs[i], 0x3033, &st);
                    e_GetConfigAttrib(v->dpy, cfgs[i], 0x3040, &rt);
                }
                if (!(st & 0x0004) || !(rt & 0x0004)) continue;
                V s = e_CreateWindowSurface(v->dpy, cfgs[i], window, NULL);
                if (!s && e_CreatePlatformWindowSurface) {
                    s = e_CreatePlatformWindowSurface(v->dpy, cfgs[i], window, NULL);
                }
                if (s) {
                    v->cfg = cfgs[i];
                    v->surf = s;
                    made = 1;
                }
            }
        }

        ab_hook_remove();

        if (!made) {
            BRIDGE_WARN("bridge: 没有能建窗口 surface 的 ANGLE config（共 %d 个）win=%p %dx%d",
                           (int)ncfg, window, w, h);
            goto fail;
        }
    }

    {
        const I ctxattr[] = { 0x3098, 2, 0x3038 };   /* CONTEXT_CLIENT_VERSION=2 */
        v->ctx = e_CreateContext(v->dpy, v->cfg, (V)0, ctxattr);
        if (!v->ctx) {
            BRIDGE_WARN("bridge: eglCreateContext(ANGLE) 失败 err=0x%x",
                           e_GetError ? (unsigned)e_GetError() : 0u);
            goto fail;
        }
    }
    if (!e_MakeCurrent(v->dpy, v->surf, v->surf, v->ctx)) {
        BRIDGE_WARN("bridge: eglMakeCurrent(ANGLE) 失败 err=0x%x",
                       e_GetError ? (unsigned)e_GetError() : 0u);
        goto fail;
    }
    G.GenTextures(1, &v->tex);
    G.BindTexture(0x0DE1, v->tex);
    G.TexParameteri(0x0DE1, 0x2801, 0x2601);   /* MIN_FILTER=LINEAR */
    G.TexParameteri(0x0DE1, 0x2800, 0x2601);   /* MAG_FILTER=LINEAR */
    G.TexParameteri(0x0DE1, 0x2802, 0x812F);   /* WRAP_S=CLAMP_TO_EDGE */
    G.TexParameteri(0x0DE1, 0x2803, 0x812F);   /* WRAP_T=CLAMP_TO_EDGE */
    G.PixelStorei(0x0D05, 4);                  /* PACK/PACK_ALIGNMENT=4 */

    {
        unsigned vs = G.CreateShader(0x8B31), fs = G.CreateShader(0x8B30);
        G.ShaderSource(vs, 1, &VS, NULL);
        G.ShaderSource(fs, 1, &FS, NULL);
        G.CompileShader(vs);
        G.CompileShader(fs);
        v->prog = G.CreateProgram();
        G.AttachShader(v->prog, vs);
        G.AttachShader(v->prog, fs);
        G.LinkProgram(v->prog);
        G.UseProgram(v->prog);
        v->a_pos = G.GetAttribLocation(v->prog, "a_pos");
        v->a_uv = G.GetAttribLocation(v->prog, "a_uv");
        v->u_tex = G.GetUniformLocation(v->prog, "u_tex");
    }

    /* Return control of the thread's EGL binding to the caller. */
    e_MakeCurrent(v->dpy, (V)0, (V)0, (V)0);
    ab_set_busy(0);
    v->ready = 1;
    return v;

fail:
    if (v->dpy && e_MakeCurrent) e_MakeCurrent(v->dpy, (V)0, (V)0, (V)0);
    if (v->surf && e_DestroySurface) e_DestroySurface(v->dpy, v->surf);
    if (v->ctx && e_DestroyContext) e_DestroyContext(v->dpy, v->ctx);
    ab_set_busy(0);
    free(v);
    return NULL;
}

int ab_view_frame(void *st, const unsigned char *rgba, int w, int h) {
    ab_view *v = (ab_view *)st;
    static int fails = 0;
    if (!v || !v->ready) return 0;
    ab_set_busy(1);
    if (!e_MakeCurrent(v->dpy, v->surf, v->surf, v->ctx)) {
        if (fails++ < 3) BRIDGE_WARN("bridge: frame makeCurrent 失败 err=0x%x",
                                        e_GetError ? (unsigned)e_GetError() : 0u);
        ab_set_busy(0);
        return 0;
    }
    G.Viewport(0, 0, v->w, v->h);
    G.BindTexture(0x0DE1, v->tex);
    if (!v->tex_inited || w != v->w || h != v->h) {
        G.TexImage2D(0x0DE1, 0, 0x1908 /*RGBA*/, w, h, 0, 0x1908, 0x1401 /*UNSIGNED_BYTE*/, rgba);
        v->tex_inited = 1;
        v->w = w; v->h = h;
    } else {
        G.TexSubImage2D(0x0DE1, 0, 0, 0, w, h, 0x1908, 0x1401, rgba);
    }
    G.UseProgram(v->prog);
    if (v->a_pos >= 0) {
        G.EnableVertexAttribArray((unsigned)v->a_pos);
        G.VertexAttribPointer((unsigned)v->a_pos, 2, 0x1406 /*FLOAT*/, 0, 16, QUAD);
    }
    if (v->a_uv >= 0) {
        G.EnableVertexAttribArray((unsigned)v->a_uv);
        G.VertexAttribPointer((unsigned)v->a_uv, 2, 0x1406, 0, 16, QUAD + 2);
    }
    G.DrawArrays(0x0005 /*TRIANGLE_STRIP*/, 0, 4);
    int ok = e_SwapBuffers(v->dpy, v->surf);
    if (!ok && fails++ < 3) {
        BRIDGE_WARN("bridge: eglSwapBuffers(ANGLE) 失败 err=0x%x",
                       e_GetError ? (unsigned)e_GetError() : 0u);
    }
    e_MakeCurrent(v->dpy, (V)0, (V)0, (V)0);
    ab_set_busy(0);
    return ok;
}

void ab_view_destroy(void *st) {
    ab_view *v = (ab_view *)st;
    if (!v) return;
    ab_set_busy(1);
    if (e_DestroySurface && v->surf) {
        e_MakeCurrent(v->dpy, (V)0, (V)0, (V)0);
        e_DestroySurface(v->dpy, v->surf);
    }
    if (e_DestroyContext && v->ctx) { e_MakeCurrent(v->dpy, (V)0, (V)0, (V)0); e_DestroyContext(v->dpy, v->ctx); }
    ab_set_busy(0);
    free(v);
}
