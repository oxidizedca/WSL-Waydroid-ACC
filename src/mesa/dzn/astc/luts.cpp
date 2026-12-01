#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include "texcompress_astc_luts.h"
static unsigned pos;
template<class T>void add(const char*name,const T*data,size_t n){fprintf(stderr,"%s %u\n",name,pos);for(size_t i=0;i<n;i++){uint32_t x=data[i];if(fwrite(&x,4,1,stdout)!=1)abort();}pos+=n;}
int main(int argc,char** argv){if(argc!=3)return 1;auto&L=Granite::get_astc_luts();auto&T=L.get_partition_table(atoi(argv[1]),atoi(argv[2]));
add("RemainingBitsToEndpointQuantizer",&L.color_endpoint.lut[0][0][0],sizeof L.color_endpoint.lut/2);
add("EndpointUnquantize",L.color_endpoint.unquant_lut,L.color_endpoint.unquant_offset);
add("WeightQuantizer",&L.weights.lut[0][0],sizeof L.weights.lut);
add("WeightUnquantize",L.weights.unquant_lut,L.weights.unquant_offset);
add("TritQuintDecode",L.integer.trits_quints,sizeof L.integer.trits_quints/2);
add("PartitionTable",T.lut_buffer.data(),T.lut_buffer.size());}
