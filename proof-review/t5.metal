// EXPECT: valid; indexes 0, 1, 2 at 64, 68, 72; o[0] loads member 8, o[1] member 9, o[2] member 10 (flag words are 0 to 7)
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float, access::write> a, texture2d<float, access::write> b [[texture(1)]], texture2d<float, access::write> c, device uint* o [[buffer(0)]]) {
  o[2] = c.get_num_mip_levels(); o[1] = b.get_num_mip_levels(); o[0] = a.get_num_mip_levels();
}
