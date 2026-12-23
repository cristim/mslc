// EXPECT: valid
// A matrix column is never packed and a member has its declared type, in a file that names a packed type too.
// DISASM-MATCH: OpConstant %int 1111
// DISASM-NOT: OpConstant %int 2222
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int g(vec<T, N> v) { return 1111; }
template <typename T, int N> static int g(packed_vec<T, N> v) { return 2222; }
struct S { float3 a; };
static S operator+(S x, S y) { return x; }
kernel void k(device int* o [[buffer(0)]]) {
  float3x3 m(1.0f);
  S s; s.a = float3(1.0f);
  o[0] = g(transpose(m)[0]) + g((m * m)[0]) + g(float3x3(m)[1]) + g((s + s).a);
}
