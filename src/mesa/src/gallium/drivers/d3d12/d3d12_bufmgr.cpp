/*
 * Copyright © Microsoft Corporation
 *
 * Permission is hereby granted, free of charge, to any person obtaining a
 * copy of this software and associated documentation files (the "Software"),
 * to deal in the Software without restriction, including without limitation
 * the rights to use, copy, modify, merge, publish, distribute, sublicense,
 * and/or sell copies of the Software, and to permit persons to whom the
 * Software is furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice (including the next
 * paragraph) shall be included in all copies or substantial portions of the
 * Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.  IN NO EVENT SHALL
 * THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
 * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS
 * IN THE SOFTWARE.
 */

#include "d3d12_bufmgr.h"
#include "d3d12_context.h"
#include "d3d12_format.h"
#include "d3d12_screen.h"

#include "pipebuffer/pb_buffer.h"
#include "pipebuffer/pb_bufmgr.h"

#include "util/format/u_format.h"
#include "util/u_memory.h"

#include <dxguids/dxguids.h>
#include <initializer_list>

#include "util/simple_mtx.h"

// Each private GPU heap slot owns one D3D12 resource. Reuse begins after Mesa
// releases its reference and the submission fence signals completion.
static constexpr unsigned small_limit = 64 * 1024;
static constexpr unsigned heap_limit = 16, slots_per_heap = 64;
static constexpr uint64_t slot_bytes = D3D12_DEFAULT_RESOURCE_PLACEMENT_ALIGNMENT;

struct small_buffer_pool {
   simple_mtx_t mutex;
   ID3D12Heap *heaps[heap_limit];
   unsigned num_heaps, next_offset;
   struct pb_buffer *held[heap_limit * slots_per_heap];
   unsigned count, heads[1 + small_limit / D3D12_TEXTURE_DATA_PLACEMENT_ALIGNMENT];
   unsigned next[heap_limit * slots_per_heap];
};

class small_pool_guard {
   simple_mtx_t *m;
public:
   explicit small_pool_guard(simple_mtx_t *mutex) : m(mutex) { simple_mtx_lock(m); }
   ~small_pool_guard() { simple_mtx_unlock(m); }
   small_pool_guard(const small_pool_guard &) = delete;
   small_pool_guard &operator=(const small_pool_guard &) = delete;
};

// The original whole-BO cache stays in front of the pool. Pass eligibility
// through its synchronous provider callback without changing the cache key.
thread_local bool d3d12_small_default_request;

/* Only the four UNORM renderable formats in init_texture can reach here.
 * Heap, layout, bind, usage and storage sample count are fixed by that gate. */
struct private_tex_key {
   unsigned format, target, width, height, layers, last_level, samples, flags;
   bool operator==(const private_tex_key &o) const {
      return format == o.format && target == o.target && width == o.width && height == o.height &&
             layers == o.layers && last_level == o.last_level && samples == o.samples && flags == o.flags;
   }
};
// Limits are per bufmgr (one Mesa screen), not per format or process tree.
static constexpr uint64_t buffer_budget = uint64_t(heap_limit) * slots_per_heap * slot_bytes;
static constexpr uint64_t texture_budget = (1ull << 30) - buffer_budget;
static constexpr unsigned texture_slots = 8192, hash_slots = 2048;
static_assert(buffer_budget == (64ull << 20) && texture_budget == (960ull << 20));
struct private_tex_entry {
   private_tex_key key;
   d3d12_bo *bo;
   unsigned key_next, id_next, older, newer;
};
struct private_tex_pool {
   private_tex_entry e[texture_slots + 1]; // Zero is the null link.
   unsigned keys[hash_slots], ids[hash_slots];
   unsigned high, free_head, oldest, newest;
   uint64_t bytes;
};
static unsigned tex_hash(const private_tex_key &k)
{
   uint32_t h = 2166136261u;
   for (unsigned v : {k.width, k.height, k.target, k.format, k.layers, k.last_level, k.samples, k.flags})
      h = (h ^ v) * 16777619u;
   return (h ^ (h >> 16)) % hash_slots;
}
static private_tex_key tex_key(const pipe_resource *p)
{
   return {p->format, p->target, p->width0, p->height0, p->array_size,
           p->last_level, p->nr_samples, p->flags};
}

struct d3d12_bufmgr {
   struct pb_manager base;
   small_buffer_pool pool;
   private_tex_pool textures;

   struct d3d12_screen *screen;
};

extern const struct pb_vtbl d3d12_buffer_vtbl;

static inline struct d3d12_bufmgr *
d3d12_bufmgr(struct pb_manager *mgr)
{
   assert(mgr);

   return (struct d3d12_bufmgr *)mgr;
}

static void
describe_direct_bo(char *buf, struct d3d12_bo *ptr)
{
   sprintf(buf, "d3d12_bo<direct,%p,0x%x>", ptr->res, (unsigned)ptr->estimated_size);
}

static void
describe_suballoc_bo(char *buf, struct d3d12_bo *ptr)
{
   char res[128];
   uint64_t offset;
   d3d12_bo *base = d3d12_bo_get_base(ptr, &offset);
   describe_direct_bo(res, base);
   sprintf(buf, "d3d12_bo<suballoc<%s>,0x%x,0x%x>", res,
           (unsigned)ptr->buffer->base.size, (unsigned)offset);
}

void
d3d12_debug_describe_bo(char *buf, struct d3d12_bo *ptr)
{
   if (ptr->buffer)
      describe_suballoc_bo(buf, ptr);
   else
      describe_direct_bo(buf, ptr);
}

struct d3d12_bo *
d3d12_bo_wrap_res(struct d3d12_screen *screen, ID3D12Resource *res, enum d3d12_residency_status residency)
{
   struct d3d12_bo *bo;

   bo = MALLOC_STRUCT(d3d12_bo);
   if (!bo)
      return NULL;
   memset(bo, 0, offsetof(d3d12_bo, local_context_states));

   D3D12_RESOURCE_DESC desc = GetDesc(res);
   unsigned array_size = desc.Dimension == D3D12_RESOURCE_DIMENSION_TEXTURE3D ? 1 : desc.DepthOrArraySize;
   unsigned total_subresources = desc.MipLevels * array_size * d3d12_non_opaque_plane_count(desc.Format);
   bool supports_simultaneous_access = d3d12_resource_supports_simultaneous_access(&desc);

   pipe_reference_init(&bo->reference, 1);
   bo->screen = screen;
   bo->res = res;
   bo->unique_id = p_atomic_inc_return(&screen->resource_id_generator);
   if (!supports_simultaneous_access)
      d3d12_resource_state_init(&bo->global_state, total_subresources, false);

   bo->residency_status = residency;
   bo->last_used_timestamp = 0;
   desc.Flags &= ~D3D12_RESOURCE_FLAG_ALLOW_UNORDERED_ACCESS;
   bo->estimated_size = GetResourceAllocationInfo(screen->dev, 0, 1, &desc).SizeInBytes;
   if (residency == d3d12_resident) {
      mtx_lock(&screen->submit_mutex);
      list_add(&bo->residency_list_entry, &screen->residency_list);
      mtx_unlock(&screen->submit_mutex);
   }

   return bo;
}

static bool texture_idle(d3d12_bo *bo, uint64_t completed)
{
   return __atomic_load_n(&bo->reference.count, __ATOMIC_ACQUIRE) == 1 &&
          bo->last_used_fence <= completed;
}

// All shapes share the LRU. A hit moves its entry to the tail.
static void unlink_age(private_tex_pool &p, unsigned i)
{
   auto &e = p.e[i];
   if (e.older) p.e[e.older].newer = e.newer; else p.oldest = e.newer;
   if (e.newer) p.e[e.newer].older = e.older; else p.newest = e.older;
}
static void append_age(private_tex_pool &p, unsigned i)
{
   auto &e = p.e[i];
   e.older = p.newest;
   e.newer = 0;
   if (p.newest) p.e[p.newest].newer = i; else p.oldest = i;
   p.newest = i;
}
static void remove_tex(private_tex_pool &p, unsigned i)
{
   auto &e = p.e[i];
   unsigned *link = &p.keys[tex_hash(e.key)];
   while (*link != i) link = &p.e[*link].key_next;
   *link = e.key_next;
   link = &p.ids[e.bo->unique_id % hash_slots];
   while (*link != i) link = &p.e[*link].id_next;
   *link = e.id_next;
   unlink_age(p, i);
   p.bytes -= e.bo->estimated_size;
   e.bo = nullptr;
   e.key_next = p.free_head;
   p.free_head = i;
}

d3d12_bo *acc_take_rgba(struct d3d12_screen *screen, const pipe_resource *resource)
{
   auto *mgr = d3d12_bufmgr(screen->bufmgr);
   auto &p = mgr->textures;
   const auto key = tex_key(resource);
   const unsigned hash = tex_hash(key);
   small_pool_guard lock(&mgr->pool.mutex);
   if (!screen->fence) return nullptr;
   bool checked = false;
   uint64_t completed = 0;
   for (unsigned i = p.keys[hash]; i; i = p.e[i].key_next) {
      auto &e = p.e[i];
      if (!(e.key == key) || __atomic_load_n(&e.bo->reference.count, __ATOMIC_ACQUIRE) != 1)
         continue;
      if (!checked) {
         completed = screen->fence->GetCompletedValue();
         if (completed == UINT64_MAX) return nullptr;
         checked = true;
      }
      if (texture_idle(e.bo, completed)) {
         if (p.newest != i) { unlink_age(p, i); append_age(p, i); }
         d3d12_bo_reference(e.bo);
         return e.bo;
      }
   }
   return nullptr;
}

void acc_keep_rgba(struct d3d12_screen *screen, const pipe_resource *resource, d3d12_bo *bo)
{
   const uint64_t bytes = bo->estimated_size;
   if (!bytes || bytes > texture_budget) return;
   auto *mgr = d3d12_bufmgr(screen->bufmgr);
   auto &p = mgr->textures;
   const auto key = tex_key(resource);
   const unsigned kh = tex_hash(key), idh = bo->unique_id % hash_slots;
   d3d12_bo *drop[32];
   unsigned count = 0;
   {
      small_pool_guard lock(&mgr->pool.mutex);
      if (p.bytes > texture_budget - bytes || (!p.free_head && p.high == texture_slots)) {
         if (!screen->fence) return;
         const uint64_t completed = screen->fence->GetCompletedValue();
         if (completed == UINT64_MAX) return;
         unsigned victims[ARRAY_SIZE(drop)];
         uint64_t remaining = p.bytes;
         // Bound work under the lock. If the eligible prefix can't free enough,
         // leave every entry alone and use the new resource outside the pool.
         for (unsigned i = p.oldest, scanned = 0; i && scanned < 128 && count < ARRAY_SIZE(drop);
              i = p.e[i].newer, ++scanned) {
            if (!texture_idle(p.e[i].bo, completed)) continue;
            victims[count++] = i;
            remaining -= p.e[i].bo->estimated_size;
            if (remaining <= texture_budget - bytes) break;
         }
         if (!count || remaining > texture_budget - bytes) return;
         for (unsigned n = 0; n < count; ++n) {
            drop[n] = p.e[victims[n]].bo;
            remove_tex(p, victims[n]);
         }
      }
      unsigned i = p.free_head;
      if (i) p.free_head = p.e[i].key_next; else i = ++p.high;
      d3d12_bo_reference(bo);
      p.e[i] = {key, bo, p.keys[kh], p.ids[idh], 0, 0};
      p.keys[kh] = p.ids[idh] = i;
      append_age(p, i);
      p.bytes += bytes;
   }
   for (unsigned n = 0; n < count; ++n) d3d12_bo_unreference(drop[n]);
}

void acc_forget_rgba(struct d3d12_screen *screen, d3d12_bo *bo)
{
   if (!screen->bufmgr || !bo) return;
   auto *mgr = d3d12_bufmgr(screen->bufmgr);
   auto &p = mgr->textures;
   {
      small_pool_guard lock(&mgr->pool.mutex);
      unsigned i = p.ids[bo->unique_id % hash_slots];
      while (i && p.e[i].bo != bo) i = p.e[i].id_next;
      if (!i) return;
      remove_tex(p, i);
   }
   d3d12_bo_unreference(bo);
}

static struct pb_buffer *
take_idle_small_buffer(struct d3d12_bufmgr *mgr, uint64_t size, const pb_desc *desc)
{
   if (!size || size > small_limit || size % D3D12_TEXTURE_DATA_PLACEMENT_ALIGNMENT)
      return nullptr;

   auto &p = mgr->pool;
   small_pool_guard lock(&p.mutex);
   unsigned bucket = size / D3D12_TEXTURE_DATA_PLACEMENT_ALIGNMENT;
   uint64_t completed = 0;
   bool sampled = false;
   for (unsigned link = p.heads[bucket]; link; link = p.next[link - 1]) {
      auto *buf = p.held[link - 1];
      if (buf->base.usage != desc->usage ||
          (1u << buf->base.alignment_log2) < desc->alignment ||
          __atomic_load_n(&buf->base.reference.count, __ATOMIC_ACQUIRE) != 1)
         continue;
      auto *bo = d3d12_buffer(buf)->bo;
      if (__atomic_load_n(&bo->reference.count, __ATOMIC_ACQUIRE) != 1)
         continue;
      if (!mgr->screen->fence)
         return nullptr;
      if (!sampled) {
         completed = mgr->screen->fence->GetCompletedValue();
         if (completed == UINT64_MAX) // Device removed, never treat as idle.
            return nullptr;
         sampled = true;
      }
      if (bo->last_used_fence > completed)
         continue;
      struct pb_buffer *result = nullptr;
      pb_reference(&result, buf);
      return result;
   }
   return nullptr;
}

static bool
place_small_buffer(struct d3d12_bufmgr *mgr, const D3D12_RESOURCE_DESC &rd,
                   const D3D12_HEAP_PROPERTIES &props, ID3D12Resource **out)
{
   auto *device = mgr->screen->dev;
   const auto info = GetResourceAllocationInfo(device, 0, 1, &rd);
   if (!info.SizeInBytes || info.SizeInBytes > slot_bytes ||
       !info.Alignment || slot_bytes % info.Alignment)
      return false;

   auto &p = mgr->pool;
   small_pool_guard lock(&p.mutex);
   if (!p.num_heaps || p.next_offset == slots_per_heap) {
      if (p.num_heaps == heap_limit)
         return false;
      D3D12_HEAP_DESC hd = {};
      hd.SizeInBytes = slots_per_heap * slot_bytes;
      hd.Alignment = slot_bytes;
      hd.Properties = props;
      hd.Flags = D3D12_HEAP_FLAG_ALLOW_ONLY_BUFFERS;
      ID3D12Heap *heap = nullptr;
      if (FAILED(device->CreateHeap(&hd, IID_PPV_ARGS(&heap))))
         return false;
      p.heaps[p.num_heaps++] = heap;
      p.next_offset = 0;
   }
   if (FAILED(device->CreatePlacedResource(p.heaps[p.num_heaps - 1],
              p.next_offset * slot_bytes, &rd, D3D12_RESOURCE_STATE_COMMON,
              nullptr, IID_PPV_ARGS(out))))
      return false;
   ++p.next_offset;
   return true;
}

static void
remember_small_buffer(struct d3d12_bufmgr *mgr, struct pb_buffer *buf)
{
   auto &p = mgr->pool;
   small_pool_guard lock(&p.mutex);
   unsigned i = p.count++;
   unsigned bucket = buf->base.size / D3D12_TEXTURE_DATA_PLACEMENT_ALIGNMENT;
   assert(i < ARRAY_SIZE(p.held) && bucket < ARRAY_SIZE(p.heads));
   pb_reference(&p.held[i], buf);
   p.next[i] = p.heads[bucket];
   p.heads[bucket] = i + 1;
}

static struct d3d12_bo *
create_direct_bo(struct d3d12_bufmgr *mgr, uint64_t size, const pb_desc *pb_desc,
                 bool eligible, bool *placed)
{
   auto *screen = mgr->screen;
   ID3D12Device *dev = screen->dev;
   ID3D12Resource *res;

   D3D12_RESOURCE_DESC res_desc;
   res_desc.Dimension = D3D12_RESOURCE_DIMENSION_BUFFER;
   res_desc.Format = DXGI_FORMAT_UNKNOWN;
   res_desc.Alignment = 0;
   res_desc.Width = size;
   res_desc.Height = 1;
   res_desc.DepthOrArraySize = 1;
   res_desc.MipLevels = 1;
   res_desc.SampleDesc.Count = 1;
   res_desc.SampleDesc.Quality = 0;
   res_desc.Flags = (screen->max_feature_level >= D3D_FEATURE_LEVEL_11_0) ? D3D12_RESOURCE_FLAG_ALLOW_UNORDERED_ACCESS : D3D12_RESOURCE_FLAG_NONE;
   res_desc.Layout = D3D12_TEXTURE_LAYOUT_ROW_MAJOR;

   D3D12_HEAP_TYPE heap_type = D3D12_HEAP_TYPE_DEFAULT;
   if (pb_desc->usage & PB_USAGE_CPU_READ)
      heap_type = D3D12_HEAP_TYPE_READBACK;
   else if (pb_desc->usage & PB_USAGE_CPU_WRITE)
      heap_type = D3D12_HEAP_TYPE_UPLOAD;

   D3D12_HEAP_FLAGS heap_flags = screen->support_create_not_resident ?
      D3D12_HEAP_FLAG_CREATE_NOT_RESIDENT : D3D12_HEAP_FLAG_NONE;
   enum d3d12_residency_status init_residency = screen->support_create_not_resident ?
      d3d12_evicted : d3d12_resident;

   D3D12_HEAP_PROPERTIES heap_pris = GetCustomHeapProperties(dev, heap_type);
   if (eligible && heap_type == D3D12_HEAP_TYPE_DEFAULT &&
       place_small_buffer(mgr, res_desc, heap_pris, &res)) {
      auto *bo = d3d12_bo_wrap_res(screen, res, d3d12_permanently_resident);
      if (bo) {
         *placed = true;
         return bo;
      }
      res->Release();
   }
   HRESULT hres = dev->CreateCommittedResource(&heap_pris,
                                               heap_flags,
                                               &res_desc,
                                               D3D12_RESOURCE_STATE_COMMON,
                                               NULL,
                                               IID_PPV_ARGS(&res));

   if (FAILED(hres))
      return NULL;

   return d3d12_bo_wrap_res(screen, res, init_residency);
}

struct d3d12_bo *
d3d12_bo_wrap_buffer(struct d3d12_screen *screen, struct pb_buffer *buf)
{
   struct d3d12_bo *bo;

   bo = MALLOC_STRUCT(d3d12_bo);
   if (!bo)
      return NULL;
   memset(bo, 0, offsetof(d3d12_bo, local_context_states));

   pipe_reference_init(&bo->reference, 1);
   bo->screen = screen;
   bo->buffer = buf;
   bo->unique_id = p_atomic_inc_return(&screen->resource_id_generator);
   bo->residency_status = d3d12_evicted;

   return bo;
}

void
d3d12_bo_unreference(struct d3d12_bo *bo)
{
   if (bo == NULL)
      return;

   assert(pipe_is_referenced(&bo->reference));

   if (pipe_reference_described(&bo->reference, NULL,
                                (debug_reference_descriptor)
                                d3d12_debug_describe_bo)) {
      if (bo->buffer)
         pb_reference(&bo->buffer, NULL);

      mtx_lock(&bo->screen->submit_mutex);

      if (bo->residency_status == d3d12_resident)
         list_del(&bo->residency_list_entry);

      /* MSVC's offsetof fails when the name is ambiguous between struct and function */
      typedef struct d3d12_context d3d12_context_type;
      list_for_each_entry(d3d12_context_type, ctx, &bo->screen->context_list, context_list_entry)
         if (ctx->id == D3D12_CONTEXT_NO_ID)
            util_dynarray_append_typed(&ctx->recently_destroyed_bos, uint64_t, bo->unique_id);

      mtx_unlock(&bo->screen->submit_mutex);

      d3d12_resource_state_cleanup(&bo->global_state);
      if (bo->res)
         bo->res->Release();

      uint64_t mask = bo->local_context_state_mask;
      while (mask) {
         int ctxid = u_bit_scan64(&mask);
         d3d12_destroy_context_state_table_entry(&bo->local_context_states[ctxid]);
      }

      FREE(bo);
   }
}

void *
d3d12_bo_map(struct d3d12_bo *bo, D3D12_RANGE *range)
{
   struct d3d12_bo *base_bo;
   D3D12_RANGE offset_range = {0, 0};
   uint64_t offset;
   void *ptr;

   base_bo = d3d12_bo_get_base(bo, &offset);

   if (!range || range->Begin >= range->End) {
      offset_range.Begin = static_cast<size_t>(offset);
      offset_range.End = static_cast<size_t>(offset + d3d12_bo_get_size(bo));
      range = &offset_range;
   } else {
      offset_range.Begin = static_cast<size_t>(range->Begin + offset);
      offset_range.End = static_cast<size_t>(range->End + offset);
      range = &offset_range;
   }

   if (FAILED(base_bo->res->Map(0, range, &ptr)))
      return NULL;

   return (uint8_t *)ptr + (range ? range->Begin : 0);
}

void
d3d12_bo_unmap(struct d3d12_bo *bo, D3D12_RANGE *range)
{
   struct d3d12_bo *base_bo;
   D3D12_RANGE offset_range = {0, 0};
   uint64_t offset;

   base_bo = d3d12_bo_get_base(bo, &offset);

   if (!range || range->Begin >= range->End) {
      offset_range.Begin = static_cast<size_t>(offset);
      offset_range.End = static_cast<size_t>(offset + d3d12_bo_get_size(bo));
      range = &offset_range;
   } else {
      offset_range.Begin = static_cast<size_t>(range->Begin + offset);
      offset_range.End = static_cast<size_t>(range->End + offset);
      range = &offset_range;
   }

   base_bo->res->Unmap(0, range);
}

static void
d3d12_buffer_destroy(void *winsys, struct pb_buffer *pbuf)
{
   struct d3d12_buffer *buf = d3d12_buffer(pbuf);

   if (buf->map)
      d3d12_bo_unmap(buf->bo, &buf->range);
   d3d12_bo_unreference(buf->bo);
   FREE(buf);
}

static void *
d3d12_buffer_map(struct pb_buffer *pbuf,
                 enum pb_usage_flags flags,
                 void *flush_ctx)
{
   return d3d12_buffer(pbuf)->map;
}

static void
d3d12_buffer_unmap(struct pb_buffer *pbuf)
{
}

static void
d3d12_buffer_get_base_buffer(struct pb_buffer *buf,
                             struct pb_buffer **base_buf,
                             pb_size *offset)
{
   *base_buf = buf;
   *offset = 0;
}

static enum pipe_error
d3d12_buffer_validate(struct pb_buffer *pbuf,
                      struct pb_validate *vl,
                      enum pb_usage_flags flags )
{
   /* Always pinned */
   return PIPE_OK;
}

static void
d3d12_buffer_fence(struct pb_buffer *pbuf,
                   struct pipe_fence_handle *fence )
{
}

const struct pb_vtbl d3d12_buffer_vtbl = {
   d3d12_buffer_destroy,
   d3d12_buffer_map,
   d3d12_buffer_unmap,
   d3d12_buffer_validate,
   d3d12_buffer_fence,
   d3d12_buffer_get_base_buffer
};

static struct pb_buffer *
d3d12_bufmgr_create_buffer(struct pb_manager *pmgr,
                           pb_size size,
                           const struct pb_desc *pb_desc)
{
   struct d3d12_bufmgr *mgr = d3d12_bufmgr(pmgr);
   struct d3d12_buffer *buf;

   const bool eligible = d3d12_small_default_request && size && size <= small_limit &&
                         !(size % D3D12_TEXTURE_DATA_PLACEMENT_ALIGNMENT) &&
                         pb_desc->usage == PB_USAGE_GPU_READ_WRITE;
   if (eligible) {
      if (auto *idle = take_idle_small_buffer(mgr, size, pb_desc))
         return idle;
   }
   bool placed = false;
   buf = CALLOC_STRUCT(d3d12_buffer);
   if (!buf)
      return NULL;

   pipe_reference_init(&buf->base.base.reference, 1);
   buf->base.base.alignment_log2 = static_cast<uint8_t>(util_logbase2(pb_desc->alignment));
   buf->base.base.usage = static_cast<uint16_t>(pb_desc->usage);
   buf->base.vtbl = &d3d12_buffer_vtbl;
   buf->base.base.size = size;
   buf->range.Begin = 0;
   buf->range.End = static_cast<size_t>(size);

   buf->bo = create_direct_bo(mgr, size, pb_desc, eligible, &placed);
   if (!buf->bo) {
      FREE(buf);
      return NULL;
   }

   if (pb_desc->usage & PB_USAGE_CPU_READ_WRITE) {
      buf->map = d3d12_bo_map(buf->bo, &buf->range);
      if (!buf->map) {
         d3d12_bo_unreference(buf->bo);
         FREE(buf);
         return NULL;
      }
   }

   if (placed)
      remember_small_buffer(mgr, &buf->base);
   return &buf->base;
}

static void
d3d12_bufmgr_flush(struct pb_manager *mgr)
{
   /* No-op */
}

static void
d3d12_bufmgr_destroy(struct pb_manager *_mgr)
{
   struct d3d12_bufmgr *mgr = d3d12_bufmgr(_mgr);
   // Upper buffer managers have already been destroyed. Release retained BO
   // references before their heaps, while the screen and submit mutex exist.
   for (unsigned i = 1; i <= mgr->textures.high; ++i)
      if (auto *bo = mgr->textures.e[i].bo) d3d12_bo_unreference(bo);
   while (mgr->pool.count)
      pb_reference(&mgr->pool.held[--mgr->pool.count], nullptr);
   while (mgr->pool.num_heaps)
      mgr->pool.heaps[--mgr->pool.num_heaps]->Release();
   simple_mtx_destroy(&mgr->pool.mutex);
   FREE(mgr);
}

static bool
d3d12_bufmgr_is_buffer_busy(struct pb_manager *_mgr, struct pb_buffer *_buf)
{
   /* We're only asked this on buffers that are known not busy */
   return false;
}

struct pb_manager *
d3d12_bufmgr_create(struct d3d12_screen *screen)
{
   struct d3d12_bufmgr *mgr;

   mgr = CALLOC_STRUCT(d3d12_bufmgr);
   if (!mgr)
      return NULL;

   mgr->base.destroy = d3d12_bufmgr_destroy;
   mgr->base.create_buffer = d3d12_bufmgr_create_buffer;
   mgr->base.flush = d3d12_bufmgr_flush;
   mgr->base.is_buffer_busy = d3d12_bufmgr_is_buffer_busy;

   simple_mtx_init(&mgr->pool.mutex, mtx_plain);
   mgr->screen = screen;

   return &mgr->base;
}
