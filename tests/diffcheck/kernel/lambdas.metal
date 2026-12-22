// RUN: grid=16 local=8 cases=3
// Lambda expressions and trailing return types: a lambda called where it is written and through a variable,
// a written return type that truncates, decltype of the parameters. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
auto cut(float x) -> int { return x; }
auto wider(int a, float b) -> decltype(a + b) { return a; }
kernel void k(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]]) {
	auto scale = [](float x) { return x * 2.5f; };
	auto trunc_to_int = [](float x) -> int { return x; };
	o[g * 4 + 0] = scale(float(g)) + scale(1.0f);
	o[g * 4 + 1] = wider(int(g), 0.5f) / 4.0f;
	o[g * 4 + 2] = [](float a, float b) { return a - b * 3.0f; }(float(g), 2.0f);
	oi[g * 4 + 0] = trunc_to_int(float(g) * 0.75f) + cut(float(g) * 1.5f);
	oi[g * 4 + 1] = [](int n) { int s = 0; for (int j = 0; j <= n; ++j) { s += j; } return s; }(int(g));
}
