// EXPECT: valid
// MSL 2.12.1, C++17: an array<T, N> argument beside a scalar one takes the array<> overload, by value and by const
// reference, and is read (f and g give an element); "const" on a parameter by value is no part of the signature.
// DISASM: OpConstant %int 22
// DISASM: OpConstant %int 44
// DISASM-NOT: OpConstant %int 33
#include <metal_stdlib>
using namespace metal;
static uint f(array<uint, 3> a, uint b) { return a[1] + b * 22; }
static uint f(thread uint *a, uint b) { return 33; }
static uint g(const thread array<uint, 3> &a, uint b) { return a[2] + b * 44; }
static uint g(thread uint *a, uint b) { return 33; }
static uint h(const array<uint, 3> a);
static uint h(array<uint, 3> a) { return a[0]; }
static uint h(float a) { return 33; }
kernel void k(device uint *o [[buffer(0)]]) {
  array<uint, 3> x = { { o[1], o[2], o[3] } };
  o[0] = f(x, o[4]) + g(x, o[5]) + h(x);
}
