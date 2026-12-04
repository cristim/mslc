// RUN: grid=8 local=8 cases=3
// A default added by a later declaration is not visible to calls written above that declaration, so overload
// resolution above it picks the earlier viable overload just as Apple does. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;

constant int kTable[2] = { 4, 8 };

float f(int a) { return float(a) + 100.0f; }
float f(float a, float b) { return a + b; }

float call_before(float x) { return f(x); }
template <typename T>
float tmpl_before(T x) { return f(x); }

float f(float a, float b = 2.0f);

float call_after(float x) { return f(x); }

float u(float a, float b, float c = 1.0f);
float u_mid(float x) { return u(x, 4.0f); }
float u(float a, float b = 2.0f, float c);
float u(float a, float b, float c) { return a + b * 10.0f + c * 100.0f; }

template <typename T, int N = 0>
T bracket_shift(T v, int x = kTable[N < 1] >> 1) { return v + T(x); }

float sizeof_expr(int a, int x = sizeof(a + 1)) { return float(x); }

kernel void k(device float* o [[buffer(0)]], uint g [[thread_position_in_grid]]) {
	float x = float(g) + 0.5f;
	o[g * 4 + 0] = call_before(x);
	o[g * 4 + 1] = tmpl_before(x);
	o[g * 4 + 2] = call_after(x);
	o[g * 4 + 3] = u_mid(x) + u(x) + bracket_shift(x) + sizeof_expr(int(g));
}
