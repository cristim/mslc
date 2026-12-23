// EXPECT: valid
// Function templates deduce T, C, R and n from matrix<T, C, R> and packed_vec<T, n> parameters.
// DISASM-MATCH: OpTypeMatrix %v4float 2
// DISASM-MATCH: OpTypeMatrix %v2half 3
#include <metal_stdlib>
using namespace metal;
template <typename T, int C, int R> static T trace(matrix<T, C, R> m) {
  T s = 0;
  for (int i = 0; i < min(C, R); ++i) { s += m[i][i]; }
  return s;
}
template <typename T, int C, int R> static int shape(const thread matrix<T, C, R>& m) { return C * 100 + R * 10 + int(sizeof(T)); }
template <int C> static int columns(matrix<float, C, 2> m) { return C; }
template <typename T> static T corner(matrix<T, 3, 3> m) { return m[2][2]; }
template <typename T, int C, int R> static vec<T, R> apply(matrix<T, C, R> m, vec<T, C> v) { return m * v; }
template <typename T, int N> static T total(packed_vec<T, N> v) {
  T s = 0;
  for (int i = 0; i < N; ++i) { s += v[i]; }
  return s;
}
template <typename T, int N> static int length_of(const thread packed_vec<T, N>& v) { return N * 10 + int(sizeof(v)); }
template <typename T, int N> static int stored(device const packed_vec<T, N>* v) { return N * int(sizeof(v[0])); }
// The more specialised of two templates wins.
template <typename T, int C, int R> static int pick(matrix<T, C, R> m) { return 1; }
template <typename T> static int pick(matrix<T, 2, 2> m) { return 2; }
template <> int pick(matrix<float, 4, 4> m) { return 3; }
kernel void k(device float* out [[buffer(0)]], device const packed_vec<float, 3>* in [[buffer(1)]]) {
  float2x4 a = float2x4(2.0f);
  half3x2 b = half3x2(3.0h);
  float3x3 c = float3x3(1.0f);
  packed_float3 p = in[0];
  packed_short2 q = packed_short2(1, 2);
  out[0] = trace(a) + float(trace(b)) + corner(c) + total(p) + float(total(q));
  out[1] = float(shape(a) + shape(b) + columns(float4x2(1.0f)) + length_of(p) + length_of(q) + stored(in));
  out[2] = apply(a, float2(1)).w + float(pick(float2x2(1.0f)) * 10 + pick(c));
  out[3] = trace<float, 3, 3>(c) + float(pick(float4x4(1.0f)));
}
