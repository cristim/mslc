// EXPECT: error of arrays in device or constant memory
// MSL 2.12.1.3, C++17: rows in a buffer are not lowered.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint *o [[buffer(0)]], constant uint (&a [[buffer(1)]])[2][3]) { o[0] = a[1][2]; }
