#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
// 1 ULP of slack on the squared lengths is not enough (dot rounds differently), so four.
// DIFFCHECK-ULP: lsq_f 4
// DIFFCHECK-ULP: dsq_f 4
// DIFFCHECK-ULP: lsq_h 4
kernel void k(device const float* a [[buffer(0)]], device const half* h [[buffer(1)]],
	device float* next_f [[buffer(2)]], device half* next_h [[buffer(3)]],
	device float* lsq_f [[buffer(4)]], device float* dsq_f [[buffer(5)]], device half* lsq_h [[buffer(6)]],
	device float4* vec_f [[buffer(7)]], device half4* next_hv [[buffer(8)]],
	uint i [[thread_position_in_grid]]) {
	const float x = a[i], y = a[i ^ 1], z = a[i ^ 2];
	next_f[i] = nextafter(x, y);
	next_h[i] = nextafter(h[i], h[i ^ 1]);
	const float3 p = float3(x, y, z), q = float3(a[i ^ 3], a[i ^ 4], a[i ^ 5]);
	lsq_f[i] = length_squared(p);
	dsq_f[i] = distance_squared(p, q);
	lsq_h[i] = length_squared(half3(h[i], h[i ^ 1], h[i ^ 2]));
	const float4 v = float4(x, y, z, a[i ^ 3]);
	vec_f[i] = nextafter(v, float4(a[i ^ 6]));
	next_hv[i] = nextafter(half4(h[i], h[i ^ 1], h[i ^ 2], h[i ^ 3]), half4(h[i ^ 4]));
}
