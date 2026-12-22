// EXPECT: valid; function constant guards: indexes 0 and 1 listed whatever the constant is
#include <metal_stdlib>
using namespace metal;
constant bool on [[function_constant(0)]];
kernel void k(texture2d<uint, access::write> a [[texture(0), function_constant(on)]], texture2d<uint, access::write> b [[texture(1)]], device uint* o [[buffer(0)]]) {
  uint n = b.get_num_mip_levels();
  if (on) { n += a.get_num_mip_levels(); }
  o[0] = n;
}
