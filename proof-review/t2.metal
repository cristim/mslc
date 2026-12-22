// EXPECT: valid; MSL 6.13.1/6.13.2 say a 1D texture always answers 0: result 0, no slot for it (branch as written pushes a count)
#include <metal_stdlib>
using namespace metal;
kernel void k(texture1d<uint, access::write> a [[texture(0)]], texture1d_array<uint, access::write> b [[texture(1)]], device uint* o [[buffer(0)]]) {
  o[0] = a.get_num_mip_levels(); o[1] = b.get_num_mip_levels();
}
