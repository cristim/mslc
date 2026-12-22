// EXPECT error: an array length is not a constant (vector component and derived float).
#include <metal_stdlib>
using namespace metal;
constant int2 v [[function_constant(0)]];
kernel void k(device int* out [[buffer(0)]]) { int a[v.x]; a[0] = 1; out[0] = a[0]; }
