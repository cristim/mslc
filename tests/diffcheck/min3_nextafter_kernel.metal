#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
// Signed zero: fmin and fmax leave which zero of -0, +0 open, and Apple and lavapipe pick differently, so
// the min3, max3 and median3 buffers allow one ULP, which is what makes the two zeros compare equal.
// A NaN beside two numbers leaves fmedian3 free to answer either, so the median is compared with the NaN
// replaced, and the specified cases (two NaNs, three NaNs) on their own.
// DIFFCHECK-ULP: fmin3_f 1
// DIFFCHECK-ULP: fmax3_f 1
// DIFFCHECK-ULP: fmed_f 1
// DIFFCHECK-ULP: fmed_h 1
// DIFFCHECK-ULP: fmed_nan 1
// DIFFCHECK-ULP: lsq_f 4
// DIFFCHECK-ULP: dsq_f 4
// DIFFCHECK-ULP: lsq_h 4
// DIFFCHECK-ULP: vec_f 4
kernel void k(device const float* a [[buffer(0)]], device const int* n [[buffer(1)]], device const half* h [[buffer(2)]],
	device float* fmin3_f [[buffer(3)]], device float* fmax3_f [[buffer(4)]], device float* fmed_f [[buffer(5)]],
	device int* min3_i [[buffer(6)]], device int* max3_i [[buffer(7)]], device int* med_i [[buffer(8)]],
	device float* next_f [[buffer(9)]], device half* next_h [[buffer(10)]], device half* fmed_h [[buffer(11)]],
	device float* lsq_f [[buffer(12)]], device float* dsq_f [[buffer(13)]], device half* lsq_h [[buffer(14)]],
	device float4* vec_f [[buffer(15)]], device half4* next_hv [[buffer(16)]], device float* fmed_nan [[buffer(17)]],
	uint i [[thread_position_in_grid]]) {
	const float x = a[i], y = a[i ^ 1], z = a[i ^ 2];
	fmin3_f[i] = fmin3(x, y, z);
	fmax3_f[i] = fmax3(x, y, z);
	fmed_f[i] = fmedian3(x != x ? 0.5f : x, y != y ? 0.5f : y, z != z ? 0.5f : z);
	fmed_nan[i] = fmedian3(NAN, NAN, z) + fmedian3(x, NAN, NAN) + fmedian3(NAN, NAN, NAN) * 0.0f;
	min3_i[i] = min3(n[i], n[i ^ 1], n[i ^ 2]);
	max3_i[i] = max3(n[i], n[i ^ 1], n[i ^ 2]);
	med_i[i] = median3(n[i], n[i ^ 1], n[i ^ 2]);
	next_f[i] = nextafter(x, y);
	next_h[i] = nextafter(h[i], h[i ^ 1]);
	const half ha = h[i], hb = h[i ^ 1], hc = h[i ^ 2];
	fmed_h[i] = fmedian3(ha != ha ? 0.5h : ha, hb != hb ? 0.5h : hb, hc != hc ? 0.5h : hc);
	const float3 p = float3(x, y, z), q = float3(a[i ^ 3], a[i ^ 4], a[i ^ 5]);
	lsq_f[i] = length_squared(p);
	dsq_f[i] = distance_squared(p, q);
	lsq_h[i] = length_squared(half3(h[i], h[i ^ 1], h[i ^ 2]));
	const float4 v = float4(x, y, z, a[i ^ 3]);
	const float4 u = select(v, float4(0.5f), v != v);
	vec_f[i] = fmax3(v, float4(y), z) + nextafter(v, float4(a[i ^ 6])) + fmedian3(u, u.yzwx, u.zwxy);
	next_hv[i] = nextafter(half4(h[i], h[i ^ 1], h[i ^ 2], h[i ^ 3]), half4(h[i ^ 4]));
}
