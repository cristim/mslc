// EXPECT error: bfloat beside half, and a bfloat in a constant expression
#include <metal_stdlib>
using namespace metal;
constant float c = bfloat(1.0f) + 1.0h;
kernel void k(device float* o [[buffer(0)]]) { o[0] = c; }
