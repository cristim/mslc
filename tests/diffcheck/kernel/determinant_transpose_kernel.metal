#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
// Every determinant is taken of values on a coarse grid (multiples of 1/8 in [-2, 2] for float, of 1/4 in
// [-1, 1] for half), so each product and sum is exact and the comparison is bit-exact whatever order the
// two backends expand in: a sign flip or a 1.0001 scale fails. For arbitrary values the expansion order
// matters and Apple and GLSL Determinant differ by tens of ULP (cancellation).
kernel void k(device const float4* a [[buffer(0)]], device const half4* h [[buffer(1)]],
	device float* det_f [[buffer(2)]], device half* det_h [[buffer(3)]],
	device float* det3_f [[buffer(6)]], device float* det2_f [[buffer(7)]], device half* det3_h [[buffer(8)]],
	device half* det4_h [[buffer(9)]],
	device float4* tr_f [[buffer(4)]], device half4* tr_h [[buffer(5)]],
	uint i [[thread_position_in_grid]]) {
	const float4 p = rint(clamp(a[i], -2.0f, 2.0f) * 8.0f) * 0.125f, q = rint(clamp(a[i ^ 1], -2.0f, 2.0f) * 8.0f) * 0.125f;
	const float4 r = rint(clamp(a[i ^ 2], -2.0f, 2.0f) * 8.0f) * 0.125f, s = rint(clamp(a[i ^ 3], -2.0f, 2.0f) * 8.0f) * 0.125f;
	const float4x4 m4 = float4x4(p, q, r, s);
	const float3x3 m3 = float3x3(p.xyz, q.yzw, r.zwx);
	const float2x2 m2 = float2x2(p.xy, q.zw);
	det_f[i] = determinant(m4);
	det3_f[i] = determinant(m3);
	det2_f[i] = determinant(m2);
	const half4 hp = rint(clamp(h[i], -1.0h, 1.0h) * 4.0h) * 0.25h, hq = rint(clamp(h[i ^ 1], -1.0h, 1.0h) * 4.0h) * 0.25h;
	det_h[i] = determinant(half2x2(hp.xy, hq.zw));
	det3_h[i] = determinant(half3x3(hp.xyz, hq.yzw, hp.zwx));
	det4_h[i] = determinant(half4x4(hp, hq, hp.wzyx, hq.wzyx));
	const float4x4 t = transpose(m4);
	tr_f[i] = t[1] + transpose(float2x4(p, q))[1].xyxy;
	tr_h[i] = transpose(half4x4(hp, hq, hp, hq))[2];
}
