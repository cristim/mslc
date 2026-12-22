// EXPECT error a bfloat and a half in the two arms of a conditional
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = o[1] > 0 ? b[0] : h[0]; }
