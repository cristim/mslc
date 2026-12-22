// EXPECT: error (loud); 4294967295 elements at texture(1): no hang, no wrap
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 4294967295> t [[texture(1)]]) { o[0] = t[0].read(uint2(0)).x; }
