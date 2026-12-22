// EXPECT: error is not an array of 4 elements
// MSL 2.12.1.3, C++17: a pointer is not an array.
#include <metal_stdlib>
using namespace metal;
static uint h(constant uint (&a)[4]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]], constant uint *a [[buffer(1)]]) { o[0] = h(a); }
