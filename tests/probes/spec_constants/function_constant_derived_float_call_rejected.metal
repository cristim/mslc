// EXPECT: error mslc lowers such an initialiser only with literals, constants, operators, conversions and constructors
#include <metal_stdlib>
using namespace metal;
constant float s [[function_constant(0)]];
constant float t = max(s, 1.0f);
kernel void k(device float* out [[buffer(0)]]) { out[0] = t; }
