// Android x86_64: fast path for opaque sRGB RGBA8888 screencaps of any valid dimensions.
// Exit 75 requests a fresh platform capture while stdout is still empty.
#include <arpa/inet.h>
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include "libdeflate.h"

static void be32(unsigned char *p, uint32_t v) {
    v = htonl(v);
    memcpy(p, &v, 4);
}
static size_t chunk(unsigned char *p, const char type[4], uint32_t n) {
    be32(p, n); memcpy(p + 4, type, 4);
    be32(p + 8 + n, libdeflate_crc32(0, p + 4, n + 4));
    return n + 12;
}
static int write_all(const unsigned char *p, size_t n) {
    while (n) {
        ssize_t k = write(1, p, n > 262144 ? 262144 : n);
        if (k < 0 && errno == EINTR) continue;
        if (k <= 0) return 1;
        p += k; n -= k;
    }
    return 0;
}
// Drain the raw frame so the platform screencap producer can finish before the caller retries.
static int unsupported(void) {
    unsigned char discard[8192];
    while (fread(discard, 1, sizeof discard, stdin)) {}
    return ferror(stdin) ? 1 : 75;
}
/* Coalesce the PNG headers, CRCs and compressed bytes into the same large
 * ADB writes. Only the first/last partial block needs an extra copy. */
enum { BATCH = 256 * 1024, IDAT_BYTES = 4 * 1024 * 1024 };
static unsigned char batch[BATCH];
static size_t used;
static int emit(const unsigned char *p, size_t n) {
    while (n) {
        if (!used && n >= BATCH) {
            size_t whole = n - n % BATCH;
            if (write_all(p, whole)) return 1;
            p += whole; n -= whole;
        } else {
            size_t k = n < BATCH-used ? n : BATCH-used;
            memcpy(batch+used,p,k); used+=k; p+=k; n-=k;
            if (used == BATCH) {
                if (write_all(batch,used)) return 1;
                used=0;
            }
        }
    }
    return 0;
}

/* Consecutive IDATs carry one zlib stream. Chunk lengths and CRCs are
 * independent of the total compressed length (which is a size_t). */
static int emit_png(const uint32_t h[4], const unsigned char *data, size_t len) {
    unsigned char header[64]="\x89PNG\r\n\x1a\n", *p=header+8;
    be32(p+8,h[0]); be32(p+12,h[1]); memcpy(p+16,"\x08\x06\0\0\0",5);
    p+=chunk(p,"IHDR",13);
    memset(p+8,8,4); p+=chunk(p,"sBIT",4);
    p[8]=0; p+=chunk(p,"sRGB",1);
    if (emit(header,p-header)) return 1;
    while (len) {
        uint32_t n=len>IDAT_BYTES ? IDAT_BYTES : (uint32_t)len;
        unsigned char tag[8], crc[4];
        be32(tag,n); memcpy(tag+4,"IDAT",4);
        be32(crc,libdeflate_crc32(libdeflate_crc32(0,tag+4,4),data,n));
        if (emit(tag,8) || emit(data,n) || emit(crc,4)) return 1;
        data+=n; len-=n;
    }
    unsigned char end[12];
    return emit(end,chunk(end,"IEND",0)) || write_all(batch,used);
}
int main(void) {
    uint32_t h[4];
    if (fread(h,1,sizeof h,stdin) != sizeof h) return 1;
    if (!h[0] || !h[1] || h[0]>INT32_MAX || h[1]>INT32_MAX ||
        h[2]!=1 || h[3]!=1) return unsupported();
    size_t stride, pitch, bytes;
    if (__builtin_mul_overflow((size_t)h[0],(size_t)4,&stride) ||
        __builtin_add_overflow(stride,(size_t)1,&pitch) ||
        __builtin_mul_overflow(pitch,(size_t)h[1],&bytes) || bytes>PTRDIFF_MAX)
        return unsupported();
    unsigned char *rows=malloc(bytes);
    if (!rows) return unsupported();
    int rc=1;
    for (uint32_t y=0; y<h[1]; ++y) {
        unsigned char *row=rows+pitch*y;
        if (fread(row+1,1,stride,stdin)!=stride) goto done;
        row[0]=1;
        unsigned char opaque=255;
        for (size_t i=4;i<=stride;i+=4) opaque &= row[i];
        if (opaque!=255) {free(rows); return unsupported();}
        for (size_t i=stride;i>4;--i) row[i]-=row[i-4];
    }
    if (fgetc(stdin)!=EOF || ferror(stdin)) goto done;
    rc=75;
    struct libdeflate_compressor *c=libdeflate_alloc_compressor(1);
    if (!c) goto done;
    size_t bound=libdeflate_zlib_compress_bound(c,bytes);
    unsigned char *data=bound>=bytes && bound<=PTRDIFF_MAX ? malloc(bound) : NULL;
    if (data) {
        size_t len=libdeflate_zlib_compress(c,rows,bytes,data,bound);
        if (len) rc=emit_png(h,data,len); /* no fallback after output starts */
        free(data);
    }
    libdeflate_free_compressor(c);
done:
    free(rows);
    return rc;
}
