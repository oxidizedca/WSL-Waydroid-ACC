/* D3D12: ASTC LDR -> RGBA8, with the decoder pre-linked to NIR at the
 * Gallium boundary. Included here to reuse the upstream payload/LUT helpers. */
#include <zlib.h>
#include "compiler/nir/nir_serialize.h"
#include "util/blob.h"
#include "st_acc_astc_data.h"

static void *
acc_create_decoder(struct st_context *st, unsigned key)
{
   unsigned char *bytes = malloc(acc_nir[key].raw);
   if (!bytes)
      return NULL;
   uLongf len = acc_nir[key].raw;
   if (uncompress(bytes, &len, acc_nir[key].data, acc_nir[key].packed) != Z_OK ||
       len != acc_nir[key].raw) {
      free(bytes);
      return NULL;
   }
   struct blob_reader rd;
   blob_reader_init(&rd, bytes, len);
   nir_shader *nir = nir_deserialize(NULL, st->screen->nir_options[MESA_SHADER_COMPUTE], &rd);
   free(bytes);
   if (!nir || rd.overrun) {
      ralloc_free(nir);
      return NULL;
   }
   struct pipe_compute_state state = {.ir_type = PIPE_SHADER_IR_NIR, .prog = nir};
   return st->pipe->create_compute_state(st->pipe, &state);
}

bool
st_acc_astc_decode(struct st_context *st, uint8_t *data, unsigned stride,
                   mesa_format fmt, struct pipe_resource *dst)
{
   unsigned ix = util_format_linear(fmt) - PIPE_FORMAT_ASTC_4x4;
   if (ix >= 14 || !data || !st->screen->nir_options[MESA_SHADER_COMPUTE])
      return false;
   unsigned key = ix + (_mesa_is_format_srgb(fmt) ? 14 : 0);
   uint32_t bit = 1u << key;
   if (st->acc_astc.failed & bit)
      return false;
   void *shader = st->acc_astc.shader[key];
   if (!shader) {
      /* Record the first upload for this footprint and color space. Create its decoder on repeat use. */
      if (!(st->acc_astc.seen & bit)) {
         st->acc_astc.seen |= bit;
         return false;
      }
      if (!st->acc_astc.lut_attempted) {
         st->acc_astc.lut_attempted = true;
         if (!initialize_astc_decoder(st)) {
            st->acc_astc.failed = UINT32_MAX;
            return false;
         }
      }
      shader = acc_create_decoder(st, key);
      if (!shader) {
         st->acc_astc.failed |= bit;
         return false;
      }
      st->acc_astc.shader[key] = shader;
   }

   unsigned bw, bh;
   _mesa_get_format_block_size(fmt, &bw, &bh);
   struct pipe_sampler_view *partition = get_astc_partition_table_view(st, bw, bh);
   if (!partition)
      return false;
   unsigned nx = DIV_ROUND_UP(dst->width0, bw), ny = DIV_ROUND_UP(dst->height0, bh);
   struct pipe_sampler_view *payload = create_astc_cs_payload_view(st, data, stride, nx, ny);
   if (!payload)
      return false;

   struct pipe_context *pipe = st->pipe;
   struct pipe_sampler_view *views[] = {
      st->texcompress_compute.astc_luts[0], st->texcompress_compute.astc_luts[1],
      st->texcompress_compute.astc_luts[2], st->texcompress_compute.astc_luts[3],
      st->texcompress_compute.astc_luts[4], partition, payload,
   };
   const struct pipe_image_view image = {
      .resource = dst, .format = PIPE_FORMAT_R8G8B8A8_UINT,
      .access = PIPE_IMAGE_ACCESS_WRITE, .shader_access = PIPE_IMAGE_ACCESS_WRITE,
   };
   const struct pipe_grid_info grid = {
      .block = {bw,bh,4}, .grid = {DIV_ROUND_UP(nx, 2),DIV_ROUND_UP(ny, 2),1},
   };
   cso_set_compute_shader_handle(st->cso_context, shader);
   pipe->set_sampler_views(pipe, MESA_SHADER_COMPUTE, 0, 7, 0, views);
   pipe->set_shader_images(pipe, MESA_SHADER_COMPUTE, 0, 1, 0, &image);
   pipe->launch_grid(pipe, &grid);
   pipe->memory_barrier(pipe, PIPE_BARRIER_TEXTURE | PIPE_BARRIER_IMAGE);
   cso_set_compute_shader_handle(st->cso_context, NULL);
   pipe->set_sampler_views(pipe, MESA_SHADER_COMPUTE, 0, 0, 7, NULL);
   pipe->set_shader_images(pipe, MESA_SHADER_COMPUTE, 0, 0, 1, NULL);
   if (st->cp)
      ST_SET_STATES(st->ctx->NewDriverState, st->cp->affected_states);
   pipe->sampler_view_release(pipe, payload);
   return true;
}

void
st_acc_astc_finish(struct st_context *st)
{
   if (!st->acc_astc.lut_attempted)
      return;
   for (unsigned i = 0; i < ARRAY_SIZE(st->acc_astc.shader); i++)
      if (st->acc_astc.shader[i])
         st->pipe->delete_compute_state(st->pipe, st->acc_astc.shader[i]);
   /* Release the LUTs allocated before initialization completed or stopped. */
   for (unsigned i = 0; i < ARRAY_SIZE(st->texcompress_compute.astc_luts); i++)
      if (st->texcompress_compute.astc_luts[i])
         st->pipe->sampler_view_release(st->pipe, st->texcompress_compute.astc_luts[i]);
   struct hash_table *tables = st->texcompress_compute.astc_partition_tables;
   if (tables) {
      hash_table_foreach(tables, entry)
         st->pipe->sampler_view_release(st->pipe, entry->data);
      _mesa_hash_table_destroy(tables, NULL);
   }
}
