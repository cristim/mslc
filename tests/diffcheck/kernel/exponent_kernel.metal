#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
// sin and cos agree with Apple only loosely (up to ~100 ULP, and Apple flushes small results to zero), so
// the sincos results are compared rounded to 1/64.
kernel void k(device const float* a [[buffer(0)]], device const int* e [[buffer(1)]],
	device const half* ha [[buffer(2)]],
	device float* ldexp_f [[buffer(3)]], device float* frexp_m [[buffer(4)]], device int* frexp_e [[buffer(5)]],
	device float* modf_f [[buffer(6)]], device float* modf_i [[buffer(7)]],
	device float* sincos_s [[buffer(8)]], device float* sincos_c [[buffer(9)]],
	device half* ldexp_h [[buffer(10)]], device half* frexp_hm [[buffer(11)]], device int* frexp_he [[buffer(12)]],
	device half* modf_hf [[buffer(13)]], device half* modf_hi [[buffer(14)]],
	device float4* vec_f [[buffer(15)]], device int4* vec_e [[buffer(16)]], device float4* vec_w [[buffer(17)]],
	device float4* vec_l [[buffer(18)]], device float4* vec_m [[buffer(19)]],
	uint i [[thread_position_in_grid]]) {
	ldexp_f[i] = ldexp(a[i], e[i]);
	int ex;
	frexp_m[i] = frexp(a[i], ex);
	frexp_e[i] = ex;
	float whole;
	modf_f[i] = modf(a[i], whole);
	modf_i[i] = whole;
	float c;
	const float x = fmod(a[i], 8.0f);
	sincos_s[i] = rint(sincos(x, c) * 64.0f);
	sincos_c[i] = rint(c * 64.0f);
	ldexp_h[i] = ldexp(ha[i], e[i] % 40);
	int hx;
	frexp_hm[i] = frexp(ha[i], hx);
	frexp_he[i] = hx;
	half hw;
	modf_hf[i] = modf(ha[i], hw);
	modf_hi[i] = hw;
	const float4 v = float4(a[i], a[i ^ 1], a[i ^ 2], a[i ^ 3]);
	int4 ve;
	vec_f[i] = frexp(v, ve);
	vec_e[i] = ve;
	float4 vw;
	vec_m[i] = modf(v, vw);
	vec_l[i] = ldexp(v, int4(e[i], 1, e[i ^ 1], -3));
	vec_w[i] = vw;
}
