// EXPECT: error is a metal::array, a class
// MSL 2.12.1.3, C++17: array<T, N> is a class, not a built-in array.
#include <metal_stdlib>
using namespace metal;
static uint h(thread uint (&a)[3]) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { array<uint, 3> x = { { 1, 2, 3 } }; o[0] = h(x); }
