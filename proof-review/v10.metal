// EXPECT error
// An array of two bfloats is not a bfloat2.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat2* o [[buffer(0)]]) { bfloat a[2] = { 1.0bf, 2.0bf }; o[0] = a; }
