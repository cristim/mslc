// EXPECT: valid
// MSL 2.12.1: arrays of samplers and of textures in a fragment function, in set 1.
// REFLECT: { "kind": "TextureArray", "array_length": 2, "metal_index": 0, "descriptor": { "set": 1, "binding": 0 }, "texture_access": "Sample", "param_index": 0, "name": "t" }
// REFLECT: { "kind": "SamplerArray", "array_length": 3, "metal_index": 0, "descriptor": { "set": 1, "binding": 1 }, "param_index": 1, "name": "s" }
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_3
// DISASM: OpCapability SampledImageArrayNonUniformIndexing
#include <metal_stdlib>
using namespace metal;
struct In { float4 position [[position]]; float2 uv; uint which [[flat]]; };
fragment float4 f(array<texture2d<float>, 2> t [[texture(0)]], array<sampler, 3> s [[sampler(0)]],
                  In in [[stage_in]]) {
    return t[in.which].sample(s[in.which], in.uv) + t[1].sample(s[2], in.uv);
}
