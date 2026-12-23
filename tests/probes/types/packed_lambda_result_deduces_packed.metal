// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: a lambda's packed result deduces the packed T (C++ stores 22).
// DISASM: OpConstant %int 22
// DISASM-NOT: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
kernel void k(device uint *o [[buffer(0)]]) { auto l = [](uint v) { return packed_uint3(v); }; o[0] = g(l(1u)); }
