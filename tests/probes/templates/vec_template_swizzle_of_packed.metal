// EXPECT: valid
// A guard: a swizzle or a conversion of a packed vector is a vector, which vec<T, N> takes.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int g(vec<T, N> v) { return N; }
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) {
  o[0] = g(p[0].xy) + g(p[0].xyz) + g(float3(p[0])) + g(normalize(float3(p[0])));
}
