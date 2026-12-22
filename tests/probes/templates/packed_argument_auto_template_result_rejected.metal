// EXPECT: error argument 1 of the call to "f" may be a packed vector
// An auto local of a function template's packed result, whose type is not read before the call is lowered.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
template <typename T, int N> static packed_vec<T, N> pack(vec<T, N> v) { return packed_vec<T, N>(v); }
kernel void k(device int* o [[buffer(0)]]) {
  auto a = pack(float3(1.0f));
  o[0] = f(a);
}
