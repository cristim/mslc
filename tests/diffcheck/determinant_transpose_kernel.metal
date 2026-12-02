#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
// The 4x4 determinant cancels, and Apple and lavapipe expand it in a different order.
// DIFFCHECK-ULP: det_f 1024
// DIFFCHECK-ULP: det_h 32
kernel void k(device const float4* a [[buffer(0)]], device const half4* h [[buffer(1)]],
	device float* det_f [[buffer(2)]], device half* det_h [[buffer(3)]],
	device float4* tr_f [[buffer(4)]], device half4* tr_h [[buffer(5)]],
	uint i [[thread_position_in_grid]]) {
	const float4 p = a[i], q = a[i ^ 1], r = a[i ^ 2], s = a[i ^ 3];
	const float4x4 m4 = float4x4(p, q, r, s);
	const float3x3 m3 = float3x3(p.xyz, q.yzw, r.zwx);
	const float2x2 m2 = float2x2(p.xy, q.zw);
	det_f[i] = determinant(m4) + determinant(m3) * 0.0f + determinant(m2) * 0.0f;
	const half4 hp = h[i], hq = h[i ^ 1];
	det_h[i] = determinant(half2x2(hp.xy, hq.zw)) + determinant(half3x3(hp.xyz, hq.yzw, hp.zwx)) * 0.0h;
	const float4x4 t = transpose(m4);
	tr_f[i] = t[1] + transpose(float2x4(p, q))[1].xyxy;
	tr_h[i] = transpose(half4x4(hp, hq, hp, hq))[2];
}
