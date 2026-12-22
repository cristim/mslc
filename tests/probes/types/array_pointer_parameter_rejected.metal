// EXPECT: error a pointer to an array or to a function
// MSL 2.12.1.3, C++17: a pointer to an array is not lowered.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], constant uint (*a)[4] [[buffer(1)]]) { o[0] = 1; }
