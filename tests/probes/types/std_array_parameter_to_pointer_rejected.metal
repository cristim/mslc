// EXPECT: error is a metal::array, a class
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
#include <metal_stdlib>
using namespace metal;
static uint g(thread uint *a) { return a[0]; }
static uint f(array<uint, 3> a) { return g(a); }
kernel void k(device uint *o [[buffer(0)]]) { array<uint, 3> x = { { 1, 2, 3 } }; o[0] = f(x); }
