// EXPECT: error a bfloat converts implicitly only to float, and a half or float converts to bfloat only by a cast
// MSL 2.24: a program-scope constant takes no float components either.
#include <metal_stdlib>
using namespace metal;
constant bfloat3 c = bfloat3(1.0f, 2.0f, 3.0f);
kernel void k(device bfloat3* o [[buffer(0)]]) { o[0] = c; }
