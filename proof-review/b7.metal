// EXPECT error no matching function: a bfloat does not convert to half, short or int for an overload
#include <metal_stdlib>
using namespace metal;
float f(half x) { return x; }
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]]) { o[0] = f(b[0]); }
