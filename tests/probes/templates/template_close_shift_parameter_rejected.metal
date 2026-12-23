// EXPECT: error need the keyword
// Refs #535. The second parameter depends on T, also after a shift inside parentheses in the first one.
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Op { T v[N]; };
template <typename T, int N> struct Wm { T v; template <int M> int f() const { return M; } };
template <typename T> int f(Op<int, (4 >> 1)> x, Wm<T, 2> m) { return m.f<3>(); }
kernel void k(device int* o [[buffer(0)]]) { Op<int, 2> x; x.v[0] = 1; Wm<int, 2> a; a.v = o[1]; o[0] = f(x, a); }
