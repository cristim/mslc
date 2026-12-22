// matrix<T, C, R> and packed_vec<T, n> in buffers and through deducing function templates, read back by value
// (a wrong column count, row count or stride would differ).
#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=8 seed=1 cases=4 elems=128
struct P { packed_vec<float, 3> v; matrix<float, 3, 2> m; packed_vec<float, 2> w; };
template <typename T, int C, int R> static T weighted(matrix<T, C, R> m) {
  T s = 0;
  for (int c = 0; c < C; ++c) { for (int r = 0; r < R; ++r) { s += m[c][r] * T(c * R + r + 1); } }
  return s;
}
template <typename T, int N> static T weighted(packed_vec<T, N> v) {
  T s = 0;
  for (int i = 0; i < N; ++i) { s += v[i] * T(i + 1); }
  return s;
}
// The overload beside a vec<T, N> one: packed arguments take packed_vec<T, N>.
template <typename T, int N> static int form(vec<T, N> v) { return 10 + N; }
template <typename T, int N> static int form(packed_vec<T, N> v) { return 20 + N; }
// A packed argument: the template takes it exactly and a function taking float3 converts it.
template <typename T> static int which(T v) { return 30 + int(sizeof(T)); }
static int which(float3 v) { return 7; }
template <typename T> static int forward(T v) { return form(v); }
template <typename T, int C, int R> static vec<T, R> apply(const thread matrix<T, C, R>& m, vec<T, C> v) { return m * v; }
kernel void matrix_packed_vec_templates(device const P* in [[buffer(0)]], device float* out [[buffer(1)]],
    device packed_vec<float, 3>* packed [[buffer(2)]], device const matrix<half, 4, 3>* h [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
  P p = in[i];
  matrix<float, 3, 2> m = p.m;
  // Small whole numbers: the product of random ones is not rounded alike on the two sides.
  matrix<float, 3, 2> whole;
  for (uint c = 0; c < 3; ++c) { whole[c] = float2(float((i + c * 5u) % 16u), float((i * 3u + c) % 16u)); }
  float2 a = apply(whole, float3(float(i % 7u), float(i % 5u), float(i % 3u)));
  out[i * 4 + 0] = weighted(m) + weighted(p.v) + weighted(p.w);
  out[i * 4 + 1] = a.x;
  out[i * 4 + 2] = a.y;
  out[i * 4 + 3] = float(weighted(h[i]));
  packed[i] = packed_vec<float, 3>(a, p.v.z);
  out[64 + i] = float(form(p.v) * 10000 + form(float3(p.v)) * 100 + form(p.w.xy));
  packed_float3 q = p.v;
  out[80 + i] = float(which(q) * 10000 + which(float3(q)) * 100 + forward(q));
}
