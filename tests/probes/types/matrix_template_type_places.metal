// EXPECT: valid
// matrix<T, C, R> and packed_vec<T, n> wherever a type can stand (Metal 4.1, 2.3 and 2.2.3), as the types
// floatCxR, halfCxR and packed_Tn.
// DISASM-MATCH: OpTypeMatrix %v2float 3
// DISASM-MATCH: OpTypeMatrix %v4float 2
// DISASM-NOT: OpTypeMatrix %v3float 2
#include <metal_stdlib>
using namespace metal;
constant int N = 3;
typedef matrix<float, 3, 2> M32;
using P3 = packed_vec<float, N>;
static_assert(is_same_v<matrix<float, 3, 2>, float3x2>, "matrix");
static_assert(is_same_v<packed_vec<float, 3>, packed_float3>, "packed_vec");
static_assert(is_same_v<M32, float3x2>, "typedef");
static_assert(is_same<metal::matrix<half, N - 1, N + 1>, half2x4>::value, "constant sizes");
static_assert(is_same_v<P3, packed_float3>, "using");
static_assert(!is_same_v<P3, float3>, "packed is not the vector");
static_assert(is_same_v<metal::packed_vec<uint, 2>, packed_uint2>, "metal::");
static_assert(sizeof(matrix<float, 3, 2>) == 24 && alignof(matrix<float, 3, 2>) == 8, "matrix layout");
static_assert(sizeof(packed_vec<float, 3>) == 12 && alignof(packed_vec<float, 3>) == 4, "packed layout");
static_assert(sizeof(::metal::packed_vec<half, 2 + 1>) == 6, "qualified");
struct S { const matrix<float, N, 2> m; P3 p; };
template <typename T> static int size_of() { return int(sizeof(T)); }
static matrix<float, 3, 2> twice(const thread matrix<float, 3, 2>& m) { return m * 2.0f; }
static metal::packed_vec<float, 3> pass(packed_vec<float, 3> v) { return v; }
static float first(device const matrix<float, 2, 4>* m, constant packed_vec<float, 3>& v,
                   threadgroup matrix<float, 2, 4>* t) {
  t[0] = m[0];
  return t[0][1][3] + v.x;
}
kernel void k(device float* out [[buffer(0)]], device const matrix<float, 2, 4>* m [[buffer(1)]],
              constant packed_vec<float, 3>& v [[buffer(2)]], device packed_vec<float, 3>* pv [[buffer(3)]],
              uint i [[thread_position_in_grid]]) {
  threadgroup matrix<float, 2, 4> t[1];
  matrix<float, 3, 2> a = matrix<float, 3, 2>(1.0f);
  const M32 b = twice(a);
  M32 c = (matrix<float, 3, 2>)b;
  M32 d = static_cast<metal::matrix<float, 3, 2>>(c);
  thread matrix<float, 3, 2>& pa = a;
  matrix<float, 3, 2> e = matrix<float, 3, 2>{float2(1), float2(2), float2(3)};
  packed_vec<float, 3> q = pass(packed_vec<float, 3>(float3(1, 2, 3)));
  P3 r = P3{4.0f, 5.0f, 6.0f};
  pv[i] = (packed_vec<float, 3>)float3(q);
  pv[i] = static_cast<packed_vec<float, 3>>(float3(q));
  d = static_cast<matrix<float, 3, 2> >(c);
  float3 w = static_cast<vec<float, 3>>(float3(q)) + static_cast<metal::vec<float, 3>>(float3(1.0f));
  pv[i + 1] = w;
  S s = { a, r };
  out[i] = pa[0][0] + d[2][1] + e[1][0] + q.y + s.p.z + s.m[0][1] + first(m, v, t)
    + float(size_of<matrix<float, 3, 2> >() + size_of<packed_vec<float, 3>>() + int(sizeof(S)));
}
