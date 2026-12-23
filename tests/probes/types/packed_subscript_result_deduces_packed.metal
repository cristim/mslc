// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: an overloaded operator[]'s result deduces the packed T (22) or the unpacked one (11) by the overload called.
// DISASM: OpConstant %int 22
// DISASM: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
struct M { packed_uint3 p; packed_uint3 operator[](uint i) const { return p; } uint3 operator[](float v) const { return uint3(p); } };
kernel void k(device uint *o [[buffer(0)]]) { M m = { packed_uint3(1, 2, 3) }; o[0] = g(m[0u]) + g(m[0.0f]); }
