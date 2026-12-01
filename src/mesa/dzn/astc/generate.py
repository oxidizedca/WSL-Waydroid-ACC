from pathlib import Path
import os,subprocess as sp,sys,struct
old=Path(__file__).resolve().parent; mesa=Path(sys.argv[1]).resolve();o=Path('blobs.h').open('w')
def emit(name,path):
 vals=struct.iter_unpack('<I',Path(path).read_bytes());o.write('static const uint32_t '+name+'[]={\n')
 for idx,(v,) in enumerate(vals):o.write(hex(v)+(',' if idx%24!=23 else ',\n'))
 o.write('};\n')
# Vulkan 2D ASTC footprints, in VkFormat order. Use one source of truth
# for the lookup tables, workgroup geometry and the HAL format dispatch.
shapes = [(4,4),(5,4),(5,5),(6,5),(6,6),(8,5),(8,6),(8,8),
          (10,5),(10,6),(10,8),(10,10),(12,10),(12,12)]
util=mesa/'src/util'
sp.run(['g++','-std=c++17','-O2','-I'+str(util),str(old/'luts.cpp'),str(util/'texcompress_astc_luts.cpp'),'-o','lutgen'],check=True)
for w,h in shapes:
 b=f'{w}x{h}'
 with open(f'lut{b}.bin','wb') as f:sp.run(['./lutgen',str(w),str(h)],stdout=f,check=True)
 emit(f'lut{b}',f'lut{b}.bin')
 for srgb in [0,1]:
  s=(old/'decode.comp').read_text().replace('local_size_x=4,local_size_y=4',f'local_size_x={w},local_size_y={h}').replace('ivec2 texel_end;','ivec2 texel_end;uint base,pitch;').replace('coord.w*((texel_end.x+3)/4)+coord.z','base+uint(coord.w)*pitch+uint(coord.z)')
  if srgb:
   s=s.replace('DECODE_8BIT=false','DECODE_8BIT=true').replace('uvec2 pixels[]','uint pixels[]').replace('=uvec2(v.x|(v.y<<16),v.z|(v.w<<16))','=v.x|(v.y<<8)|(v.z<<16)|(v.w<<24)').replace('storeHalf(coord,uvec4(0x3c00,0,0x3c00,0x3c00))','storeHalf(coord,uvec4(255,0,255,255))')
  p=f'dec{b}{srgb}';Path(p+'.comp').write_text(s);sp.run([os.environ.get('GLSLANG', 'glslang'),'-V',p+'.comp','-o',p+'.spv'],check=True);emit(p,p+'.spv')

o.write('#define ASTC_FOOTPRINTS(X) '+ ' '.join(f'X({w},{h})' for w,h in shapes)+'\n')
