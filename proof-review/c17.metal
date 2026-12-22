// EXPECT valid; record whether the run-time matrix column index is clamped (stepIndex "matrix column" passes no length).
#include <metal_stdlib>
using namespace metal;
constant int n [[function_constant(0)]];
constant float2x2 m = float2x2(1.0f);
constant float2 x = m[n];
kernel void k(device float2* out [[buffer(0)]]) { out[0] = n < 2 ? x : float2(0.0f); }
