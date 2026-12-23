// EXPECT: error a metal::array is a class and converts to no pointer
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
#include <metal_stdlib>
using namespace metal;
template <typename T> static uint f(thread T *a) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { array<uint, 3> x = { { 1, 2, 3 } }; o[0] = f(x); }
