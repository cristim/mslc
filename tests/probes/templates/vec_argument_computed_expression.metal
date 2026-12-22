// EXPECT: valid
// A guard of the choice: library results, swizzles, members of the library and conversions are vectors.
// DISASM-MATCH: OpConstant %int 1111
// DISASM-NOT: OpConstant %int 2222
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
struct S { packed_float3 a; float3 get() const { return float3(a); } };
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) {
  S s;
  s.a = p[0];
  o[0] = f(normalize(p[0])) + f(normalize(p[0]).zyx) + f(s.get()) + f(float3(*(p + 1))) + f(float3x3(1.0f) * float3(1));
}
