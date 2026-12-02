// EXPECT: valid
// calculate_clamped_lod and calculate_unclamped_lod take a sampler and the coordinate (no array
// index) on every colour and depth texture Apple defines them on. Each is an OpImageQueryLod on the
// sampled image, the clamped one the x of its vec2 and the unclamped one the y.
// DISASM: OpCapability ImageQuery
// DISASM-MATCH: OpImageQueryLod %v2float %[0-9]+ %[0-9]+
// DISASM-MATCH: OpCompositeExtract %float %[0-9]+ 0
// DISASM-MATCH: OpCompositeExtract %float %[0-9]+ 1
#include <metal_stdlib>
using namespace metal;
struct In { float4 p [[position]]; float2 uv [[user(a)]]; };
fragment float4 f(In in [[stage_in]], texture2d<float> t [[texture(0)]], texture2d_array<float> ta [[texture(1)]], texture3d<float> t3 [[texture(2)]], texturecube<float> tc [[texture(3)]], texturecube_array<float> tca [[texture(4)]], depth2d<float> d [[texture(5)]], depth2d_array<float> da [[texture(6)]], depthcube<float> dc [[texture(7)]], depthcube_array<float> dca [[texture(8)]], sampler s [[sampler(0)]])
{
    float2 uv = in.uv;
    float r = t.calculate_clamped_lod(s, uv) + t.calculate_unclamped_lod(s, uv);
    r += ta.calculate_clamped_lod(s, uv) + t3.calculate_unclamped_lod(s, float3(uv, 0));
    r += tc.calculate_clamped_lod(s, float3(uv, 1)) + tca.calculate_unclamped_lod(s, float3(uv, 1));
    r += d.calculate_clamped_lod(s, uv) + da.calculate_unclamped_lod(s, uv) + dc.calculate_clamped_lod(s, float3(uv, 1)) + dca.calculate_unclamped_lod(s, float3(uv, 1));
    return float4(r);
}
