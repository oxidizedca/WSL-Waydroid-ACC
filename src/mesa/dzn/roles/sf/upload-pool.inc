/* Lease each SF upload region for the imported image's lifetime. Recorded command
 * buffers refer to its buffer and offset until that lifetime ends. */
#define SF_PAGE_BYTES (64u*1024u)
#define SF_CHUNK_PAGES 512u
typedef struct {Staging s;uint8_t used[SF_CHUNK_PAGES];} SfChunk;
static SfChunk sf_chunks[4];
static pthread_mutex_t sf_chunk_mu=PTHREAD_MUTEX_INITIALIZER;
static VkResult sf_up_get(AImageRec*x,VkDeviceSize bytes){
 if(!x->read_only_plane||!bytes||bytes>(8u*1024u*1024u))
  return st_make(&x->up,bytes,VK_BUFFER_USAGE_TRANSFER_SRC_BIT);
 unsigned pages=(unsigned)((bytes+SF_PAGE_BYTES-1)/SF_PAGE_BYTES);
 pthread_mutex_lock(&sf_chunk_mu);
 for(unsigned j=0;j<4;j++){SfChunk*c=sf_chunks+j;
  if(!c->s.ptr){if(st_make(&c->s,SF_PAGE_BYTES*SF_CHUNK_PAGES,VK_BUFFER_USAGE_TRANSFER_SRC_BIT)){st_drop(&c->s);break;}}
  unsigned run=0;
  for(unsigned i=0;i<SF_CHUNK_PAGES;i++){run=c->used[i]?0:run+1;if(run!=pages)continue;
   unsigned start=i+1-pages;memset(c->used+start,1,pages);
   x->chunk=j+1;x->pages=pages;x->offset=(VkDeviceSize)start*SF_PAGE_BYTES;
   x->up=(Staging){.b=c->s.b,.ptr=(char*)c->s.ptr+x->offset};
   pthread_mutex_unlock(&sf_chunk_mu);return VK_SUCCESS;}
 }
 pthread_mutex_unlock(&sf_chunk_mu);return st_make(&x->up,bytes,VK_BUFFER_USAGE_TRANSFER_SRC_BIT);
}
static void sf_up_put(AImageRec*x){
 if(!x->chunk){st_drop(&x->up);return;}
 pthread_mutex_lock(&sf_chunk_mu);
 memset(sf_chunks[x->chunk-1].used+x->offset/SF_PAGE_BYTES,0,x->pages);
 x->up=(Staging){0};x->chunk=x->pages=0;x->offset=0;
 pthread_mutex_unlock(&sf_chunk_mu);
}
static void sf_up_drain(void){
 for(unsigned i=0;i<4;i++){st_drop(&sf_chunks[i].s);memset(sf_chunks[i].used,0,SF_CHUNK_PAGES);}
}
