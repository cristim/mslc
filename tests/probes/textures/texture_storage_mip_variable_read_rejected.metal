// EXPECT: error the mip argument of read on an access::read_write texture has to be the literal 0
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d<float, access::read_write> a [[texture(0)]], device float4* o [[buffer(0)]], uint2 t [[thread_position_in_grid]]) {
  o[0] = a.read(t, t.x);
}
