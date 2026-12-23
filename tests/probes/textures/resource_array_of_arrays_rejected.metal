// EXPECT: error array<T, N> with an element that is
#include <metal_stdlib>
using namespace metal;
kernel void k(array<array<texture2d<float>, 2>, 2> t, device float* o [[buffer(0)]]) {
    o[0] = t[0][0].read(uint2(0)).x;
}
