// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: T deduced from a packed vector is the packed type, so T w[2] takes the packed
// pointer overload whether x is taken by value, by reference or by reference to const, or comes from a buffer.
// DISASM: OpConstant %int 22
// DISASM-NOT: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
template <typename T> static uint h(thread T &x) { T w[2] = { x, x }; return f(w); }
template <typename T> static uint i(const thread T &x) { T w[2] = { x, x }; return f(w); }
kernel void k(device uint *o [[buffer(0)]], device packed_uint3 *b [[buffer(1)]]) {
  packed_uint3 v(1, 2, 3);
  o[0] = g(v) + h(v) + i(v) + g(b[0]);
}
