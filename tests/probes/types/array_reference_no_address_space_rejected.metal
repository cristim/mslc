// EXPECT: error and names no address space
// MSL 2.12.1.3, C++17: a reference has an address space.
#include <metal_stdlib>
using namespace metal;
static uint h(uint (&a)[4]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = 1; }
