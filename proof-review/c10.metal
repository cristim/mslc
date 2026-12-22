// EXPECT error: self reference.
#include <metal_stdlib>
using namespace metal;
constant float s [[function_constant(0)]];
constant float t = t * s;
kernel void k(device float* out [[buffer(0)]]) { out[0] = t; }
