// EXPECT: error which may or may not be a packed vector
// MSL 2.2.3: a conditional of method results is not read for its packing, so no T is deduced from it.
#include <metal_stdlib>
using namespace metal;
static uint f(thread uint3 *a) { return 11; }
static uint f(thread packed_uint3 *a) { return 22; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
struct M { packed_uint3 p; packed_uint3 get() const { return p; } };
kernel void k(device uint *o [[buffer(0)]]) { M m = { packed_uint3(1, 2, 3) }; o[0] = g(o[1] != 0 ? m.get() : m.get()); }
