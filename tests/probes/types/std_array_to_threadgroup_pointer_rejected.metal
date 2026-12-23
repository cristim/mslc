// EXPECT: error pass a built-in threadgroup array
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
#include <metal_stdlib>
using namespace metal;
static uint f(threadgroup uint *a) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { threadgroup array<uint, 3> x; o[0] = f(x); }
