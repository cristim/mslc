// EXPECT: error a half or float converts to bfloat only by a cast
// Apple refuses bfloat3(f) with a float f.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device const float* f [[buffer(1)]]) { o[0] = bfloat3(f[0]); }
