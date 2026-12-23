// EXPECT: valid
// MSL 2.2.3, C++17 [temp.deduct.call]: a method's packed result, also through an auto function, deduces the packed T
// (22), and as_type of it to uint3 the unpacked one (11).
// DISASM: OpConstant %int 22
// DISASM: OpConstant %int 11
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
struct M { packed_uint3 p; packed_uint3 get() const { return p; } };
static auto h(M m) { return m.get(); }
kernel void k(device uint *o [[buffer(0)]]) { M m = { packed_uint3(1, 2, 3) }; o[0] = g(m.get()) + g(h(m)) + g(as_type<uint3>(m.get())); }
