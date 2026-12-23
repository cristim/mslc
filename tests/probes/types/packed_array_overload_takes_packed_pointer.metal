// EXPECT: valid
// MSL 2.2, 2.2.3, C++17 [over.ics.scs]: packed and unpacked vectors are different types, of another size.
// The packed array takes the packed pointer beside the unpacked one, and T* deduces the packed type (C++ stores 34).
// DISASM: OpConstant %int 22
// DISASM-NOT: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(thread T *a) { return sizeof(a[0]); }
kernel void k(device uint *o [[buffer(0)]]) {
  packed_uint3 w[2] = { packed_uint3(1, 2, 3), packed_uint3(4, 5, 6) };
  o[0] = f(w) + g(w);
}
