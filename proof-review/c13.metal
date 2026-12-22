// EXPECT error in Metal: constexpr initialised from a run time value.
#include <metal_stdlib>
using namespace metal;
constant float2 v [[function_constant(0)]];
constant float d = v.x * 2.0f;
kernel void k(device float* out [[buffer(0)]]) { constexpr float x = d; out[0] = x; }
