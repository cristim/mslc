#include <metal_stdlib>
using namespace metal;
// Zero, denormals, infinities, NaN and exponents far past float's range: frexp's exponent select for
// inf/NaN and the denormal decomposition each make this fail when removed, and so does ldexp's infinity select.
// RUN: grid=16 local=8 seed=1 cases=1
kernel void k(device float* ldexp_f [[buffer(0)]], device float* frexp_m [[buffer(1)]], device int* frexp_e [[buffer(2)]],
	device float* modf_f [[buffer(3)]], device float* modf_i [[buffer(4)]], uint i [[thread_position_in_grid]]) {
	const float xs[16] = {0.0f, -0.0f, 1.0f, -1.0f, INFINITY, -INFINITY, NAN, 1e-40f, -1e-40f, 3.4e38f, -3.4e38f, 2.5f, -2.5f, 0.5f, 1e-45f, 7.0f};
	const int ks[16] = {0, 5, -5, 200, -200, 1000, -1000, 300, -300, 1, 129, -149, 127, 128, 2147483647, -2147483647};
	float x = xs[i];
	ldexp_f[i] = ldexp(x, ks[i]);
	int e; frexp_m[i] = frexp(x, e); frexp_e[i] = e;
	float w; modf_f[i] = modf(x, w); modf_i[i] = w;
	ldexp_f[i + 16] = ldexp(xs[(i+3)%16], ks[(i+5)%16]);
}
