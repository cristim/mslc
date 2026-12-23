// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: operator()'s packed result deduces the packed T (C++ stores 22).
// DISASM: OpConstant %int 22
// DISASM-NOT: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
struct M { packed_uint3 p; packed_uint3 operator()() const { return p; } };
kernel void k(device uint *o [[buffer(0)]]) { M m = { packed_uint3(1, 2, 3) }; o[0] = g(m()); }
