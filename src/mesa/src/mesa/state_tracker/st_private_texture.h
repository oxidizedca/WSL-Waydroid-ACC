/* SPDX-License-Identifier: MIT */
#ifndef ST_PRIVATE_TEXTURE_H
#define ST_PRIVATE_TEXTURE_H
struct st_context;
struct pipe_resource;
struct pipe_resource *st_create_private_texture(struct st_context *st,
                                                const struct pipe_resource *templ);
#endif
