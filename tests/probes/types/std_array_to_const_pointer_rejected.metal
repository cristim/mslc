// EXPECT: error give parameter "a" the type "thread const array<uint, 3> &"
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
#include <metal_stdlib>
using namespace metal;
static uint f(const thread uint *a) { return a[0]; }
kernel void k(device uint *o [[buffer(0)]]) { const array<uint, 3> x = { { 1, 2, 3 } }; o[0] = f(x); }
