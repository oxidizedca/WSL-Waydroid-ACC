#pragma once
#include "blake3.h"

/* The broker hashes the full CPU mapping, including row padding, for comparison
 * with recovered pixels. The recovery store carries the pixels and their fds. */
static void mirror_digest(const void *pixels, size_t bytes, unsigned char digest[32])
{
    blake3_hasher hasher;
    blake3_hasher_init(&hasher);
    blake3_hasher_update(&hasher, pixels, bytes);
    blake3_hasher_finalize(&hasher, digest, 32);
}
