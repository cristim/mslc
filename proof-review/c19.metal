#include <metal_stdlib>
using namespace metal;
constant int n [[function_constant(0)]];
kernel void k(device int* out [[buffer(0)]]) { out[n] = 1; int y = n; out[1] = y; out[2] = out[3] > 0 ? n : out[4]; }
