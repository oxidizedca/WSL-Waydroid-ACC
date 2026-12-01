#pragma once
#include <stdint.h>
#define WESTON_TEXTURE_FETCH 6
struct weston_texture_ticket { uint64_t nonce; uint32_t serial, magic; };
/* Both ends place the ticket after the visible pixels of row zero. */
static inline int weston_ticket_fits(uint32_t width,uint32_t stride)
{
    return width && stride>=width && (uint64_t)(stride-width)*4>=sizeof(struct weston_texture_ticket);
}
#define WESTON_TEXTURE_MAGIC 0x36545744u
