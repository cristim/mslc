// EXPECT: valid
// The result of a template that returns packed_vec<T, N> is packed, and of one that returns vec<T, N> is not.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-MATCH: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static packed_vec<T, N> pk(vec<T, N> v) { return packed_vec<T, N>(v); }
template <typename T, int N> static vec<T, N> un(packed_vec<T, N> v) { return vec<T, N>(v); }
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
kernel void k(device int* o [[buffer(0)]], device packed_float3* p [[buffer(1)]]) {
  o[0] = f(pk(float3(1.0f)));
  o[1] = f(un(p[0]));
}
