// EXPECT: valid
// A guard: a file's own class template matrix and function template packed_vec win over the library's.
// DISASM-NOT: OpTypeMatrix
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct matrix { T x[N]; };
template <typename T> static T packed_vec(T v) { return v * T(2); }
kernel void k(device float* o [[buffer(0)]]) {
  matrix<float, 3> m;
  m.x[2] = packed_vec<float>(1.0f);
  o[0] = m.x[2] + float(sizeof(matrix<float, 3>));
}
