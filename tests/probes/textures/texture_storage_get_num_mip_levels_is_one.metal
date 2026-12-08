// EXPECT: valid
// DISASM-NOT: OpImageQueryLevels
// Apple answers the texture's level count; a Vulkan storage image view is one level, so mslc answers 1.
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d<float, access::write> w [[texture(0)]], texture2d<float, access::read_write> rw [[texture(1)]],
  device uint* o [[buffer(0)]]) {
  o[0] = w.get_num_mip_levels() + rw.get_num_mip_levels();
}
