// EXPECT valid, and the same module and reflection as master (no function constant is read by these).
#include <metal_stdlib>
using namespace metal;
constant int n [[function_constant(0)]];
constant int kLen = 2 + 1;
constant float2 kV = float2(1.0f, 2.0f);
constant int d = n * 2;
kernel void k(device float* out [[buffer(0)]]) { float a[kLen]; a[2] = kV.y; out[0] = a[2] + d; }
