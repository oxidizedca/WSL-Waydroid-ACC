#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>

/* CPU memory layout, not a GPU extent policy. stride is in RGBA8 pixels. */
static inline int rgba8_plane_bytes(int w,int h,int stride,size_t *bytes)
{
    if(w<=0 || h<=0 || stride<w || (uint64_t)stride*(unsigned)h>PTRDIFF_MAX/4)
        return 0;
    *bytes=(size_t)stride*(unsigned)h*4;
    return 1;
}

/* dst is the view returned by a successful native-window lock. dh is the
 * visible height of the current frame, including when restoring a shorter
 * history frame. Neither row padding nor pixels outside the crop are touched. */
static inline int rgba8_copy_flip(unsigned char *dst,int dw,int dh,int ds,
                                  const unsigned char *src,int sw,int sh,size_t src_bytes)
{
    size_t out_bytes,in_bytes;
    if(!dst || !src || !rgba8_plane_bytes(dw,dh,ds,&out_bytes) ||
       !rgba8_plane_bytes(sw,sh,sw,&in_bytes) || in_bytes>src_bytes ||
       (uintptr_t)dst>UINTPTR_MAX-(out_bytes-1) ||
       (uintptr_t)src>UINTPTR_MAX-(in_bytes-1)) return 0;
    size_t row=(size_t)(sw<dw?sw:dw)*4;
    for(int y=0; y<sh && y<dh; y++)
        memcpy(dst+(size_t)(dh-1-y)*ds*4,src+(size_t)y*sw*4,row);
    return 1;
}
