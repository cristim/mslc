// EXPECT: error does not fit: the texture indices up to 127
#include <metal_stdlib>
using namespace metal;
kernel void k(array<texture2d<float>, 129> t, device float* o [[buffer(0)]]) {
    o[0] = t[0].read(uint2(0)).x;
}
