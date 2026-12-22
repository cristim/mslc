#include <metal_stdlib>
using namespace metal;
constant int n [[function_constant(0)]];
constant float tab[2] = { 1.0f, 4.0f };
kernel void k(device float* out [[buffer(0)]]) { out[n] = 1.0f; out[1] = float(n); out[2] = n < 0 ? 5.0f : 6.0f; }
