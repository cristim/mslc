// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: an overloaded function's result deduces the packed T (22) or the
// unpacked one (11) by the overload called.
// DISASM: OpConstant %int 22
// DISASM: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
static packed_uint3 mk(uint v) { return packed_uint3(v); }
static uint3 mk(float v) { return uint3(1, 2, 3); }
kernel void k(device uint *o [[buffer(0)]]) { o[0] = g(mk(1u)) + g(mk(1.0f)); }
