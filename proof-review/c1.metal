// EXPECT valid. Braced derived vectors and scalars at file scope (all three spellings).
#include <metal_stdlib>
using namespace metal;
constant float2 v [[function_constant(0)]];
constant float4 a = { v.x, v.y, 1.0f, 2.0f };
constant float2 b { v.y, v.x };
constant float c = { v.x };
kernel void k(device float4* out [[buffer(0)]]) { out[0] = a + float4(b, c, c); }
