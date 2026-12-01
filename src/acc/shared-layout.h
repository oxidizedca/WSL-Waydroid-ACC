#pragma once
#include <stdint.h>

/* The nested output and physical target protocol support 8192 per axis.
 * Stride is RGBA8 pixels, not bytes. Bound the padded plane by the signed
 * 32-bit byte size used for the vendor HWC/wl_shm fallback; compute wide.
 * This is an ABI constraint, not a texture-cache or transfer budget. */
enum { ACC_SHARED_MAX_AXIS = 8192 };
static inline int acc_shared_extent(uint32_t w, uint32_t h)
{
    return w && h && w <= ACC_SHARED_MAX_AXIS && h <= ACC_SHARED_MAX_AXIS;
}
static inline int acc_shared_layout(uint32_t w, uint32_t h, uint32_t stride)
{
    return acc_shared_extent(w,h) && stride >= w &&
           (uint64_t)stride*h <= INT32_MAX/sizeof(uint32_t);
}
/* App layers keep the existing minimum; physical targets can be smaller. */
static inline int input_shape(uint32_t w, uint32_t h)
{
    return w >= 16 && h >= 16 && acc_shared_extent(w,h);
}
static inline int input_layout(uint32_t w, uint32_t h, uint32_t stride)
{
    return w >= 16 && h >= 16 && acc_shared_layout(w,h,stride);
}
