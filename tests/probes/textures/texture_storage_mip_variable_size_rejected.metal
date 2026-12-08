// EXPECT: error the mip argument of get_width on an access::write texture has to be the literal 0
#include <metal_stdlib>
using namespace metal;
kernel void hit(texture2d<float, access::write> a [[texture(0)]], device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[0] = a.get_width(t);
}
