// EXPECT: error a class and converts to no pointer, so pass a built-in threadgroup array
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer. No one reference type is right here.
#include <metal_stdlib>
using namespace metal;
static uint f(threadgroup uint *a, float b) { return 1; }
static uint f(threadgroup uint *a, uint b) { return 2; }
kernel void k(device uint *o [[buffer(0)]]) { threadgroup array<uint, 3> x; o[0] = f(x, 1u); }
