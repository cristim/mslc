// EXPECT: valid
// Refs #463: the "<" of "N < 3" is an operator, not the opening of template arguments closed by the next default's ">".
#include <metal_stdlib>
using namespace metal;
template <typename T, int N = 1, int M = 2>
T f(T v, bool p = N < 3, bool q = M > 1) { return (p && q) ? v : -v; }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = f(float(g)); }
