// EXPECT: error index 7 is outside the
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t) {
    constexpr uint i = 7;
    o[0] = t[i].read(uint2(0)).x;
}
