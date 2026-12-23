// EXPECT: error has to name an array of 4 textures or samplers
#include <metal_stdlib>
using namespace metal;
float f(array<texture2d<float>, 4> t) { return t[0].read(uint2(0)).x; }
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 2> t) {
    o[0] = f(t);
}
