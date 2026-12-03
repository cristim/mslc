#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=3
// Apple's sinpi and cospi are inexact (cospi(0) = 0.99999, 167 ULP below 1; Apple is abs-accurate only: near a zero crossing the gap reaches ~600 ULP); mslc is within 1 ULP.
// DIFFCHECK-ULP: sinpi_f 1024
// DIFFCHECK-ULP: cospi_f 1024
// DIFFCHECK-ULP: sinpi_h 0
// DIFFCHECK-ULP: cospi_h 0
kernel void k(device const float* a [[buffer(0)]], device const half* ha [[buffer(1)]],
	device float* sinpi_f [[buffer(2)]], device float* cospi_f [[buffer(3)]],
	device half* sinpi_h [[buffer(4)]], device half* cospi_h [[buffer(5)]],
	uint i [[thread_position_in_grid]]) {
	sinpi_f[i] = sinpi(a[i]);
	cospi_f[i] = cospi(a[i]);
	sinpi_h[i] = sinpi(ha[i]);
	cospi_h[i] = cospi(ha[i]);
}
