// RUN: grid=8 local=8 cases=3
// Defaults are shared by every declaration of a function: a later declaration adds one to a prototype's parameter or
// to an earlier parameter, a definition adds it to a prototype, and comparisons and shifts in a function template's
// defaults do not end the signature early. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
float u1(float a, float b);
float u1(float a, float b = 2.0f);
float u1(float a, float b) { return a + b * 10.0f; }
float u2(float a, float b, float c = 1.0f);
float u2(float a, float b = 2.0f, float c);
float u2(float a, float b, float c) { return a + b * 10.0f + c * 100.0f; }
float u3(float a, float b);
float u3(float a, float b = 3.0f) { return a * b; }
template <typename T, int N = 1, int M = 2>
T cmp(T v, bool p = N < 3, bool q = M > 1) { return (p && q) ? v : -v; }
template <typename T, int N = 4>
T shl(T v, int s = 1 << N, int t = N >> 1) { return v + T(s + t); }
kernel void k(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	float x = float(g);
	o[g * 4 + 0] = u1(x) + u1(x, 3.0f);
	o[g * 4 + 1] = u2(x) + u2(x, 4.0f) + u2(x, 4.0f, 5.0f);
	o[g * 4 + 2] = u3(x) + u3(x, 2.0f);
	o[g * 4 + 3] = cmp(x) + cmp(x, false, true) + cmp<float, 5, 0>(x) + shl(x) + shl(x, 2);
}
