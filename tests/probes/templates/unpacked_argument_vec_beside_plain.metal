// EXPECT: valid
// A guard: in a file that names no packed type no value is packed, and vec<T, N> wins over T.
// DISASM-MATCH: OpConstant %int 1111
// DISASM-NOT: OpConstant %int 2222
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int g(vec<T, N> v) { return 1111; }
template <typename T> static int g(T v) { return 2222; }
struct S { float3 a; float3 h(float3 v) const { return v; } };
static float3 operator+(float b, S x) { return x.a * b; }
static S operator+(S x, S y) { return x; }
template <typename U> struct C { U a; U get() const { return a; } };
struct M { template <typename U> U same(U u) const { return u; } };
kernel void k(device int* o [[buffer(0)]]) {
  float3x3 m(1.0f);
  S s; s.a = float3(1.0f);
  C<float3> c; c.a = float3(1.0f);
  M n;
  auto b = c.get();
  o[0] = g(transpose(m)[0]) + g((m * m)[0]) + g(float3x3(m)[1]) + g((s + s).a);
  o[1] = g(b) + g(s.h(float3(1.0f))) + g(n.same(float3(1.0f)));
}
