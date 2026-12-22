// FLAG: --storage-mip-counts
// EXPECT: error get_num_mip_levels with storage mip counts is not lowered on a texture whose [[texture]] index
// The storage mip counts are listed by Metal index.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(texture2d<float, access::write> t [[texture(c)]], device uint *o [[buffer(0)]]) {
  o[0] = t.get_num_mip_levels();
}
