// EXPECT: valid
// matrix<T, C> is matrix<T, C, C>: Apple's declaration has "int Rows = Cols".
// DISASM-MATCH: OpTypeMatrix %v3float 3
// DISASM-NOT: OpTypeMatrix %v2float 3
#include <metal_stdlib>
using namespace metal;
static_assert(is_same_v<matrix<float, 3>, float3x3>, "square");
static_assert(is_same_v<metal::matrix<half, 2>, half2x2>, "square half");
template <typename T, int N> static T corner(matrix<T, N> m) { return m[N - 1][N - 1]; }
kernel void k(device float* o [[buffer(0)]]) {
  matrix<float, 3> m(1.0f);
  o[0] = corner(m) + float(sizeof(matrix<float, 3>));
}
