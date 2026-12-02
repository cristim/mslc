#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=8 seed=1 cases=1
// DIFFCHECK-ULP: sin_f 0
// DIFFCHECK-ULP: cos_f 0
// DIFFCHECK-ULP: sin_h 0
// DIFFCHECK-ULP: cos_h 0
// Arguments whose sinpi or cospi is exactly zero, compared bit for bit so the sign of the zero counts.
kernel void k(device float* sin_f [[buffer(0)]], device float* cos_f [[buffer(1)]],
	device half* sin_h [[buffer(2)]], device half* cos_h [[buffer(3)]], uint i [[thread_position_in_grid]]) {
	const float whole[16] = {0.0f, -0.0f, 1.0f, -1.0f, 2.0f, -2.0f, 3.0f, -3.0f, 100.0f, -100.0f, 101.0f, -101.0f, 1e10f, -16777216.0f, 65536.0f, -4097.0f};
	const float halves[16] = {0.5f, -0.5f, 1.5f, -1.5f, 2.5f, -2.5f, 3.5f, -3.5f, 100.5f, -100.5f, 101.5f, -101.5f, 4194304.5f, 0.5f, 1.5f, 2.5f};
	sin_f[i] = sinpi(whole[i]);
	cos_f[i] = cospi(halves[i]);
	sin_h[i] = sinpi(half(whole[i] > 2000.0f ? 3.0f : whole[i]));
	cos_h[i] = cospi(half(halves[i] > 2000.0f ? 1.5f : halves[i]));
}
