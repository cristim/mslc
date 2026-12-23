// EXPECT: valid
// The left operand decides: packed + vector and packed / scalar are packed, whatever the right one is made of.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int g(vec<T, N> v) { return 1111; }
template <typename T, int N> static int g(packed_vec<T, N> v) { return 2222; }
struct V { packed_float3 p; packed_float3 n; float3 nn() const { return float3(n); } };
kernel void k(device int* o [[buffer(0)]], device V* v [[buffer(1)]]) {
  o[0] = g(v->p + normalize(v->n)) + g(v->p / length(v->p)) + g(v->p * dot(v->p, v->n));
  V w = v[0];
  auto a = v->p + w.nn();
  o[1] = g(a) + g(v->p - dot(v->p, v->n) * v->n);
}
