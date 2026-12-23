// RUN: grid=16 local=8 cases=3
// Lambda expressions and trailing return types: a lambda called where it is written and through a variable,
// a written return type that truncates, decltype of the parameters, captures by copy and by reference read after
// the variable changed, a mutable lambda and its copy, nested captures. Compared with Apple by value.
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

	float a = float(g);
	float sum = 0.0f;
	const int three = 3;
	auto copy = [a] { return a; };
	auto seen = [&a] { return a; };
	auto add = [&, n = a + 1.0f](float x) { sum += x * float(three) + a + n; };
	a = a * 2.0f + 100.0f;
	add(1.0f);
	add(2.0f);
	o[g * 4 + 3] = copy() * 1000.0f + seen() + sum / 8.0f;
	int n = int(g);
	auto next = [n]() mutable { return ++n; };
	int first = next();
	auto other = next;
	int second = next();
	oi[g * 4 + 2] = first + second * 100 + next() * 10000 + other() * 1000000;
	auto outer = [=] { auto inner = [&] { return a + float(n); }; return inner() + [=] { return copy(); }(); };
	a = 0.0f;
	oi[g * 4 + 3] = int(outer()) + n * 1000;
}
