// EXPECT: error outside (negative literal index)
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4> t) { o[0] = t[-1].read(uint2(0)).x; }
