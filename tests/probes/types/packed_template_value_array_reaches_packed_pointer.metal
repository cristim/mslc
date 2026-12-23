// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: the array of a deduced packed T reaches the one packed pointer (C++ stores 1,
// the first component of the second element).
// DISASM: ArrayStride 12
#include <metal_stdlib>
using namespace metal;
static uint f(thread packed_uint3 *a) { return a[1][0]; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
kernel void k(device uint *o [[buffer(0)]], device packed_uint3 *b [[buffer(1)]]) {
  packed_uint3 v(1, 2, 3);
  o[0] = g(v) + g(b[0]);
}
