// EXPECT: valid
// Refs #535. A shift inside parentheses does not make the parameter declared with it depend on the template
// parameter of the next one, so a member template is called on it without "template".
#include <metal_stdlib>
using namespace metal;
template <typename T, int N> struct Wm { T v; template <int M> int f() const { return M; } };
template <typename T> int f(Wm<int, (4 >> 1)> x, T c) { return x.f<3>() + int(c); }
kernel void k(device int* o [[buffer(0)]]) { Wm<int, 2> a; a.v = o[1]; o[0] = f(a, 3); }
