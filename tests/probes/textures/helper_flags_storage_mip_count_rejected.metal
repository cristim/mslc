// FLAG: --storage-mip-counts
// EXPECT: error not on one handed to a helper function
// cristim/mslc#514: a helper that has the texture's Metal index still has no mip count for it.
#include <metal_stdlib>
using namespace metal;
uint put(texture2d<float, access::write> t) {
  t.write(float4(0.5), uint2(0));
  return t.get_num_mip_levels();
}
kernel void k(texture2d<float, access::write> a [[texture(0)]], device uint* o [[buffer(0)]]) { o[0] = put(a); }
