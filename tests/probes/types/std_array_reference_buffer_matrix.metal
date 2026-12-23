// EXPECT: error of bool, packed vectors or matrices
// A device reference to an array of matrices is refused.
#include <metal_stdlib>
using namespace metal;
static void f(device array<float2x2, 2> &r) { r[0][0][0] = 1; }
kernel void k(device float *o [[buffer(0)]]) { o[0] = 1; }
