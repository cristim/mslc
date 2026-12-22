// RUN: grid=16 local=8 cases=3
// Lambdas in function templates and generic lambdas (auto parameters): a closure per instance of a template, a
// body per set of argument types, return types deduced for each, captures that write, and a lambda inside a
// lambda. Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
template <typename T> T run(T x) {
	T sum = T(0);
	auto add = [&](T y) { sum += y; };
	add(x);
	add(x);
	auto outer = [=] { auto inner = [&] { return sum + x; }; return inner() + x * T(2); };
	return outer() + T(2);
}
template <typename T> T copied(T n) { auto f = [=](T x) { return x + n; }; n = T(50); return f(T(2)) * T(100) + n; }
template <int N> int scaled(int x) { auto f = [=](int y) { return x * y + N; }; return f(10); }
template <typename T> T mixed(T x) { auto add = [=](auto y) { return x + T(y); }; return add(x) + add(1.0f); }
kernel void k(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]]) {
	o[g * 4 + 0] = run(float(g)) + run(1.25f);
	oi[g * 4 + 0] = run(int(g)) + scaled<1>(int(g)) * 100 + scaled<7>(3) * 10000;
	auto twice = [](auto x) { return x + x; };
	o[g * 4 + 1] = twice(float(g) * 0.5f) + float(twice(int(g))) / 4.0f;
	oi[g * 4 + 1] = int(sizeof(twice(ushort(g)))) + twice(int(g)) * 10;
	auto half_of = [](auto x) { decltype(x) y = x; return y / 2; };
	o[g * 4 + 2] = half_of(float(g));
	oi[g * 4 + 2] = half_of(int(g) + 3);
	int n = int(g);
	auto keep = [&](auto x, int y) { n += y; return x * y; };
	float a = keep(1.5f, 4);
	int b = keep(int(g), 3);
	auto later = [=](auto x) { return x + n; };
	n += 50;
	o[g * 4 + 3] = a + mixed(float(g)) + float(later(2) * 100) + copied(float(g));
	oi[g * 4 + 3] = b + n * 1000 + mixed(int(g)) * 100000;
}
