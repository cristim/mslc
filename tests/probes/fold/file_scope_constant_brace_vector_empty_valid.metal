// EXPECT: valid
// DISASM: OpConstantComposite %v4float %float_0 %float_0 %float_0 %float_0
// DISASM: OpConstantComposite %v3int %int_0 %int_0 %int_0
// DISASM: OpConstantComposite %v2bool %false %false
//
// An empty brace list makes a vector constant all zeros, also inside a struct or an array.
// SPIRV-Cross writes a zero vector constant this way in the shaders MoltenVK compiles.
#include <metal_stdlib>
using namespace metal;

struct Pair {
    float2 a;
    float2 b;
};

constant float4 zeros = {};
constant int3 ints{};
constant bool2 flags = {};
constant Pair pair = { {}, { 1.0f, 2.0f } };
constant float2 list[2] = { { 3.0f, 4.0f }, {} };

kernel void file_scope_constant_brace_vector_empty_valid(device float4 *out [[buffer(0)]])
{
    out[0] = zeros + float4(float3(ints), any(flags) ? 1.0f : 0.0f);
    out[1] = float4(pair.a, pair.b);
    out[2] = float4(list[0], list[1]);
}
