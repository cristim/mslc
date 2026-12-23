// EXPECT: valid
// matrix<T, C, R> and packed_vec<T, n> with a class template's parameters, and deduced through an instance.
// DISASM-MATCH: OpTypeMatrix %v4float 3
// DISASM-MATCH: ArrayStride 64
#include <metal_stdlib>
using namespace metal;
template <typename T, int C, int R> struct Block {
  matrix<T, C, R> m;
  packed_vec<T, C> v;
  matrix<T, C, R> get() const { return m; }
};
template <typename T> struct Box { T value; };
template <typename T, int C, int R> static T unbox(Box<matrix<T, C, R> > b) { return b.value[C - 1][R - 1]; }
template <typename T, int N> static T unpack(Box<packed_vec<T, N> > b) { return b.value[N - 1]; }
kernel void k(device float* out [[buffer(0)]], device const Block<float, 3, 4>* in [[buffer(1)]]) {
  Block<float, 3, 4> local = in[0];
  Box<matrix<float, 2, 3> > a;
  a.value = float2x3(1.0f);
  Box<packed_float2> p;
  p.value = packed_float2(3.0f, 4.0f);
  out[0] = local.get()[2][3] + local.v.z + unbox(a) + unpack(p);
}
