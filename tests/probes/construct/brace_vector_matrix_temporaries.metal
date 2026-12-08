// EXPECT: valid
// RUN: grid=8 local=8 cases=2
// DISASM: OpCompositeConstruct %v4float
// DISASM: OpCompositeConstruct %mat2v2float
// float4{...} and float2x2{...} are the braced list of that type; fewer elements zero-fill the rest.
#include <metal_stdlib>
using namespace metal;
kernel void brace_vector_matrix_temporaries(device float4* out [[buffer(0)]], device const float* in [[buffer(1)]],
                                            uint i [[thread_position_in_grid]])
{
    float a = in[i];
    float4 p = float4{1, 2, 3, 4};
    float4 q = float4{a, 2, 3};
    float4 r = float4{a};
    float2x2 m = float2x2{float2(1, 2), float2(a, 4)};
    float2x2 n = float2x2{float2(5)};
    float4 s = float4{1, 2, 3, 4}.wzyx;
    out[i] = p + q * 2.0f + r * 3.0f + float4(m[0], m[1]) + float4(n[0], n[1]) + s;
}
