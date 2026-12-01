/* Expose Android's packed BGRA_8888 external format as a native BGRA view. */
#define SF_BGRA_TOKEN UINT64_C(0x5346424700000005)
typedef struct SfConversion{struct SfConversion*next;VkAllocationCallbacks alloc;int custom;}SfConversion;
static SfConversion *sf_convs;
static int sf_known(VkSamplerYcbcrConversion h){int yes=0;LOCK;for(SfConversion*c=sf_convs;c;c=c->next)if((uintptr_t)c==(uintptr_t)h){yes=1;break;}UNLOCK;return yes;}
static VkResult sf_conv(VkDevice d,const VkSamplerYcbcrConversionCreateInfo*i,const VkAllocationCallbacks*a,VkSamplerYcbcrConversion*out){
 const VkExternalFormatANDROID*e=i->pNext;
 if(!e||e->sType!=VK_STRUCTURE_TYPE_EXTERNAL_FORMAT_ANDROID||e->pNext||e->externalFormat!=SF_BGRA_TOKEN||i->format!=VK_FORMAT_UNDEFINED||i->ycbcrModel!=VK_SAMPLER_YCBCR_MODEL_CONVERSION_RGB_IDENTITY||i->forceExplicitReconstruction||
 i->components.r||i->components.g||i->components.b||i->components.a)return VK_ERROR_FORMAT_NOT_SUPPORTED;
 SfConversion*c=a?a->pfnAllocation(a->pUserData,sizeof *c,_Alignof(SfConversion),VK_SYSTEM_ALLOCATION_SCOPE_OBJECT):malloc(sizeof *c);
 if(!c)return VK_ERROR_OUT_OF_HOST_MEMORY;memset(c,0,sizeof *c);if(a){c->custom=1;c->alloc=*a;}
 LOCK;c->next=sf_convs;sf_convs=c;UNLOCK;*out=(VkSamplerYcbcrConversion)(uintptr_t)c;return VK_SUCCESS;
}
static void sf_dc(VkDevice d,VkSamplerYcbcrConversion h,const VkAllocationCallbacks*a){
 if(!h)return;LOCK;SfConversion**p=&sf_convs;while(*p&&(uintptr_t)*p!=(uintptr_t)h)p=&(*p)->next;SfConversion*c=*p;if(c)*p=c->next;UNLOCK;
 if(c){if(c->custom)c->alloc.pfnFree(c->alloc.pUserData,c);else free(c);}
}
static VkResult sf_view(VkDevice d,const VkImageViewCreateInfo*i,const VkAllocationCallbacks*a,VkImageView*out){
 const VkSamplerYcbcrConversionInfo*c=ah_chain(i->pNext,VK_STRUCTURE_TYPE_SAMPLER_YCBCR_CONVERSION_INFO);
 if(!c)return D(CreateImageView)(d,i,a,out);if(c!=i->pNext||c->pNext||!sf_known(c->conversion))return VK_ERROR_FORMAT_NOT_SUPPORTED;
 LOCK;AImageRec*x=ah_find(i->image);int ok=x&&x->fmt==VK_FORMAT_B8G8R8A8_UNORM;UNLOCK;if(!ok||i->format!=VK_FORMAT_UNDEFINED)return VK_ERROR_FORMAT_NOT_SUPPORTED;
 VkImageViewCreateInfo v=*i;v.pNext=NULL;v.format=VK_FORMAT_B8G8R8A8_UNORM;return D(CreateImageView)(d,&v,a,out);
}
static VkResult sf_sampler(VkDevice d,const VkSamplerCreateInfo*i,const VkAllocationCallbacks*a,VkSampler*out){
 const VkSamplerYcbcrConversionInfo*c=ah_chain(i->pNext,VK_STRUCTURE_TYPE_SAMPLER_YCBCR_CONVERSION_INFO);
 if(!c)return D(CreateSampler)(d,i,a,out);if(c!=i->pNext||c->pNext||!sf_known(c->conversion))return VK_ERROR_FORMAT_NOT_SUPPORTED;
 VkSamplerCreateInfo v=*i;v.pNext=NULL;return D(CreateSampler)(d,&v,a,out);
}
