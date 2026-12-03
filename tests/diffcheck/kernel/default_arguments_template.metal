// RUN: grid=8 local=8 cases=3
// Default arguments of function templates and of member functions of class templates: a default that names the
// template parameter or a non-type default, a type parameter taken from its default when no argument gives it,
// explicit and partial explicit arguments, an explicit specialization, and a member of a class template instance.
// Compared with Apple by value.
#include <metal_stdlib>
using namespace metal;
template <typename T> T lp(T a, T b, float t = 0.5) { return a + (b - a) * t; }
template <typename T = float> T mk(T x = T(3)) { return x; }
template <typename T, int N = 4> T rep(T x, int k = N) { return x * T(k); }
template <typename T, typename U = T> U cv(T x, U y = U(7)) { return y + U(x); }
template <typename T> T clampTo(T x, T lo = T(1), T hi = T(5)) { return min(max(x, lo), hi); }
template <typename T> T sp(T x, T y = T(2)) { return x + y; }
template <> float sp<float>(float x, float y) { return x * y; }
template <typename T> struct W {
	T v;
	T m(T a, T b = T(2)) const { return v + a + b; }
	static T sm(T a = T(6)) { return a * T(2); }
};
kernel void k(device float* o [[buffer(0)]], device int* oi [[buffer(1)]], uint g [[thread_position_in_grid]]) {
	float x = float(g);
	int n = int(g);
	W<int> wi;
	wi.v = n;
	W<float> wf;
	wf.v = x;
	o[g * 8 + 0] = lp(x, 3.0f) + lp(x, 3.0f, 0.25);
	o[g * 8 + 1] = mk() + mk<float>() + mk(x);
	o[g * 8 + 2] = rep(x) + rep<float, 3>(x) + rep(x, 5);
	o[g * 8 + 3] = cv(x, 1.5f) + cv(x);
	o[g * 8 + 4] = clampTo(x) + clampTo(x, 3.0f) + clampTo(x, 3.0f, 9.0f);
	o[g * 8 + 5] = sp(x) + sp(x, 3.0f);
	o[g * 8 + 6] = wf.m(1.0f) + W<float>::sm() + W<float>::sm(x);
	oi[g * 8 + 0] = mk<int>() + mk(n) + int(rep(n)) + wi.m(1) + wi.m(1, 5) + W<int>::sm();
	oi[g * 8 + 1] = cv(n) + cv(n, 2) + sp(n) + clampTo(n);
}
