// EXPECT: error is not an array of 4 elements
// MSL 2.12.1.3, C++17: a reference to an array binds an array of its length.
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint (&a)[4]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { uint x[3] = { 1, 2, 3 }; o[0] = h(x); }
