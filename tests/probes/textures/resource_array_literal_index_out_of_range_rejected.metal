// EXPECT: error index 4 is outside the
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<float>, 4> t, device float* o [[buffer(0)]]) {
    o[0] = t[4].read(uint2(0)).x;
}
