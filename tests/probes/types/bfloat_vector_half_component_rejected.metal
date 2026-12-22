// EXPECT: error a bfloat converts implicitly only to float, and a half or float converts to bfloat only by a cast
// MSL 2.24: nor is a half, beside a bfloat2.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device const half* h [[buffer(1)]]) { o[0] = bfloat3(o[1].xy, h[0]); }
