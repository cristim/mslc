// EXPECT: valid
// MSL 2.12.1, C++17 [conv.array]: array<T, N> is a class and converts to no pointer.
// The two forms the refusal names: the array<> reference, and a built-in array for the pointer.
#include <metal_stdlib>
using namespace metal;
static uint f(thread array<uint, 3> &a) { return a[0]; }
static uint g(const thread array<uint, 3> &a) { return a[1]; }
static uint h(thread uint *a) { return a[2]; }
kernel void k(device uint *o [[buffer(0)]]) {
  array<uint, 3> x = { { 1, 2, 3 } };
  uint y[3] = { 1, 2, 3 };
  o[0] = f(x) + g(x) + h(y);
}
