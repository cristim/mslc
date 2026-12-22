// EXPECT: error is a metal::array, a class, which converts to no pointer: give parameter "a" the type "thread array<uint, 3> &", or pass a built-in array
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint *a) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { array<uint, 3> x = { { 1, 2, 3 } }; o[0] = f(x); }
