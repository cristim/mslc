// EXPECT: error the mip argument of write on an access::write texture has to be the literal 0
// Apple accepts any level; a Vulkan storage image view is one level, so only the literal 0 is lowered.
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d<float, access::write> w [[texture(0)]], uint2 t [[thread_position_in_grid]]) { w.write(float4(1), t, 1); }
