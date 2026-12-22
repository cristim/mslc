// EXPECT: error a half or float converts to bfloat only by a cast
// MSL 2.24: nor does a half splat; not measured on Apple.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device const half* h [[buffer(1)]]) { o[0] = bfloat3(h[0]); }
