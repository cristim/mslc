// EXPECT: valid; storage_mip_counts lists index 0 only: the discarded if constexpr branch asks for nothing (index 1 listed as well would be harmless but wasteful)
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::write> a [[texture(0)]], texture2d<uint, access::write> b [[texture(1)]], device uint* o [[buffer(0)]]) {
  o[0] = a.get_num_mip_levels();
  if constexpr (false) { o[1] = b.get_num_mip_levels(); }
}
