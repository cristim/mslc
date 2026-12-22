// EXPECT: valid
// MSL 2.12.1.3, C++17: array<T, N> is a class, so beside "uint (&)[3]" an array<uint, 3> takes the array<> overload.
// The reference to const and the copy are chosen the same way (44, 55), and a pointer is not (66).
// DISASM: OpConstant %int 22
// DISASM: OpConstant %int 44
// DISASM: OpConstant %int 55
// DISASM-NOT: OpConstant %int 66
// DISASM-NOT: OpConstant %int 33
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint (&a)[3]) { return 33; }
static uint f(thread array<uint, 3> &a) { return 22; }
static uint g(thread uint (&a)[3]) { return 33; }
static uint g(const thread array<uint, 3> &a) { return 44; }
static uint h(const thread uint (&a)[3]) { return 33; }
static uint h(array<uint, 3> a) { return 55; }
static uint p(thread uint *a) { return 66; }
static uint p(thread array<uint, 3> &a) { return 22; }
static uint p(thread array<uint, 4> &a) { return 33; }
kernel void k(device uint *o [[buffer(0)]]) {
  array<uint, 3> x = { { 1, 2, 3 } };
  o[0] = f(x) + g(x) + h(x) + p(x);
}
