// EXPECT: valid
// A ">>" that over-closes an earlier "<" inside "[...]" is a shift, not template arguments jumping past "]".
#include <metal_stdlib>
using namespace metal;
constant int kTable[2] = { 4, 8 };
template <typename T, int N = 0>
T f(T v, int x = kTable[N < 1] >> 1) { return v + T(x); }
kernel void k(device float* r [[buffer(0)]], uint g [[thread_position_in_grid]]) { r[g] = f(float(g)); }
