/* HWUI uploads level zero through a temporary VkImage. Copy the submitted bytes into
 * the AHB for its next importer, row by row when the source has padding. */
static void hw_bitmap_copy(VkCommandBuffer c,VkBuffer buf,VkImage im,VkImageLayout layout,uint32_t n,const VkBufferImageCopy*r){
 D(CmdCopyBufferToImage)(c,buf,im,layout,n,r);
 LOCK;AImageRec*x=ah_find(im);UNLOCK;
 if(!x||!x->bitmap||n!=1||r->imageSubresource.aspectMask!=VK_IMAGE_ASPECT_COLOR_BIT||
    r->imageSubresource.mipLevel||r->imageSubresource.baseArrayLayer||r->imageSubresource.layerCount!=1||
    r->imageOffset.x||r->imageOffset.y||r->imageOffset.z||r->imageExtent.width!=x->w||
    r->imageExtent.height!=x->h||r->imageExtent.depth!=1)return;
 VkDeviceSize pitch=(VkDeviceSize)(r->bufferRowLength?r->bufferRowLength:x->w)*x->plane.bytes,row=(VkDeviceSize)x->w*x->plane.bytes;
 if(pitch==row){VkBufferCopy b={r->bufferOffset,0,row*x->h};D(CmdCopyBuffer)(c,buf,x->down.b,1,&b);}
 else for(unsigned y=0;y<x->h;y++){VkBufferCopy b={r->bufferOffset+pitch*y,row*y,row};D(CmdCopyBuffer)(c,buf,x->down.b,1,&b);}
 VkMemoryBarrier mb={S(MEMORY_BARRIER),.srcAccessMask=VK_ACCESS_TRANSFER_WRITE_BIT,.dstAccessMask=VK_ACCESS_HOST_READ_BIT};
 D(CmdPipelineBarrier)(c,VK_PIPELINE_STAGE_TRANSFER_BIT,VK_PIPELINE_STAGE_HOST_BIT,0,1,&mb,0,NULL,0,NULL);
 track(c,im,2,layout);
}
