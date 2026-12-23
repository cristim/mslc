// EXPECT: error a bfloat converts implicitly only to float, and a half or float converts to bfloat only by a cast
// MSL 2.24: a float is no component of a bfloatN constructor. Apple: no matching constructor.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device const float* f [[buffer(1)]]) { o[0] = bfloat3(f[0], f[1], f[2]); }
