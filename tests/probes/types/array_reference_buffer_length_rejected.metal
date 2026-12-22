// EXPECT: error is not an array of 4 elements
// MSL 2.8: a buffer of another length does not bind.
#include <metal_stdlib>
using namespace metal;
static uint h(constant uint (&a)[4]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]], constant uint (&a)[5] [[buffer(1)]]) { o[0] = h(a); }
