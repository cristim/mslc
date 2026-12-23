// EXPECT: error numeric_limits of bfloat is not lowered
// Not lowered (known-issues.md).
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = numeric_limits<bfloat>::max(); }
