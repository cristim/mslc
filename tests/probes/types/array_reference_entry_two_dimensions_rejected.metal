// EXPECT: error of arrays in device or constant memory
// MSL 2.8: rows in a buffer are not lowered.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], constant uint (&a)[2][3] [[buffer(1)]]) { o[0] = a[1][2]; }
