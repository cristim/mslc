// EXPECT: valid
// MSL 2.2.3, C++17 [dcl.spec.auto]: auto takes the packed type of a method's result, and so does T from it.
// DISASM: ArrayStride 12
#include <metal_stdlib>
using namespace metal;
static uint f(thread packed_uint3 *a) { return a[1][0]; }
template <typename T> static uint g(T x) { T w[2] = { x, x }; return f(w); }
struct M { packed_uint3 p; packed_uint3 get() const { return p; } };
kernel void k(device uint *o [[buffer(0)]]) { M m = { packed_uint3(1, 2, 3) }; auto q = m.get(); o[0] = g(q); }
