// EXPECT error MSL 2.24: a bfloat does not convert to half, so it does not replicate into a half3 (45dc83a4 widens it to float first)
#include <metal_stdlib>
using namespace metal;
kernel void k(device half3* a [[buffer(0)]], device bfloat* b [[buffer(1)]]) { half3 h = b[0]; a[0] = h; }
