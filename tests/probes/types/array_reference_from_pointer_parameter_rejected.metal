// EXPECT: error is not an array of 3 elements
// MSL 2.12.1.3, C++17: a pointer parameter is not an array.
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint (&a)[3]) { return a[0]; }
static uint g(thread uint *a) { return h(a); }
kernel void k(device uint *o [[buffer(0)]]) { uint x[3] = { 1, 2, 3 }; o[0] = g(x); }
