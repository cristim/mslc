// EXPECT: valid
// An auto of a library function, a member function, as_type, arithmetic or agreeing overloads is not packed here,
// though the initialiser names a packed member: vec<T, N> is chosen.
// DISASM-MATCH: OpConstant %int 1111
// DISASM-NOT: OpConstant %int 2222
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
struct V { packed_float3 p; };
struct W { float3 a; float3 nn() const { return a; } };
template <typename T> struct C { T a; T nn() const { return a; } };
static float3 pick(float3 a) { return a; }
static float3 pick(float a) { return float3(a); }
kernel void k(device int* o [[buffer(0)]], device const V* v [[buffer(1)]]) {
  W w; w.a = float3(v[0].p);
  C<float3> c; c.a = float3(v[0].p);
  auto a = normalize(v[0].p);
  auto b = max(v[0].p, v[1].p);
  auto d = mix(v[0].p, v[1].p, 0.5f);
  auto e = cross(v[0].p, v[1].p);
  auto g = normalize(v[0].p) * 2.0f;
  auto h = w.nn();
  auto i = c.nn();
  auto j = as_type<uint3>(v[0].p);
  auto l = pick(v[0].p);
  o[0] = f(a) + f(b) + f(d) + f(e);
  o[1] = f(g) + f(h) + f(i) + f(j) + f(l);
}
