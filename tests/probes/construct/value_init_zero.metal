// EXPECT: valid
// RUN: grid=8 local=8 cases=2
// DISASM-MATCH: OpConstantNull %v3float
// T() and T{} value-initialise: zero in every component.
#include <metal_stdlib>
using namespace metal;
kernel void value_init_zero(device float4* out [[buffer(0)]], device const float* in [[buffer(1)]],
                            uint i [[thread_position_in_grid]])
{
    float3 v = float3();
    float s = float();
    int n = int();
    float2x2 m = float2x2();
    float4 w{};
    out[i] = float4(v, s + float(n)) + float4(m[0], m[1]) + w + float4(in[i]);
}
