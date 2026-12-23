// EXPECT: valid
// MSL 2.2.3, 6.5, C++17 [temp.deduct.call]: T is deduced from a packed call result inside an operator, a swizzle and
// a built-in as from any other value.
#include <metal_stdlib>
using namespace metal;
template <typename T> static T twice(T x) { return x + x; }
struct M { packed_float3 p; packed_float3 get() const { return p; } };
kernel void k(device float *o [[buffer(0)]]) {
  M m = { packed_float3(o[0], o[1], o[2]) };
  float3 a = twice(m.get() * 2.0f);
  float3 b = twice(normalize(m.get()));
  float3 c = twice(m.get().xyz);
  float3 d = twice(m.get() + m.get());
  float3 e = twice(max(m.get(), 0.0f));
  o[0] = a.x + b.x + c.x + d.x + e.x;
}
