// EXPECT: valid
// A stepped pointer's element, a member function's and an operator's declared result, a function template
// returning its argument's type and a parameter deduced as T keep packing: f(packed_vec<T, N>) is chosen.
// DISASM-MATCH: OpConstant %int 2222
// DISASM-NOT: OpConstant %int 1111
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> static int f(vec<T, N> v) { return 1111; }
template <typename T, int N> static int f(packed_vec<T, N> v) { return 2222; }
template <typename T> static T same(T v) { return v; }
template <typename T> static int forward(T v) { return f(v); }
struct S {
  packed_float3 a;
  packed_float3 get() const { return a; }
  packed_float3 operator()(int i) const { return a; }
};
static packed_float3 operator+(S x, S y) { return x.a; }
static int stepped(device const packed_float3* p, int i) { return f(*(p + i)); }
kernel void k(device int* o [[buffer(0)]], device const packed_float3* p [[buffer(1)]]) {
  S s;
  s.a = p[0];
  packed_float3 a = p[0];
  device const packed_float3* q = p + 1;
  o[0] = f(*(p + 1)) + stepped(p, 1);
  o[1] = f(*q++) + f(q[1]);
  o[2] = f(s.get()) + f(s(1)) + f(s + s);
  o[3] = f(same(a)) + forward(a);
}
