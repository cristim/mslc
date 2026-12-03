// EXPECT: valid
// The bindless fixture: arrays of 16384 textures and 512 samplers behind one argument buffer, indexed by
// [[flat]] stage inputs, which are not dynamically uniform. One binding each, with the array's length as the
// descriptor count, and the index, the access chain, the loads and the sampled image carry NonUniform.
// REFLECT: { "name": "textures", "kind": "Texture", "id": 0, "array_length": 16384, "offset": 0, "size": 131072, "descriptor": { "set": 1, "binding": 1 }, "descriptor_type": "SampledImage", "texture_access": "Sample" }
// REFLECT: { "name": "samplers", "kind": "Sampler", "id": 16384, "array_length": 512, "offset": 131072, "size": 4096, "descriptor": { "set": 1, "binding": 2 }, "descriptor_type": "Sampler" }
// REFLECT: "encoded_length": 135168, "alignment": 8
// DISASM: OpCapability SampledImageArrayDynamicIndexing
// DISASM: OpCapability SampledImageArrayNonUniformIndexing
// DISASM: OpCapability ShaderNonUniform
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_16384
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_512
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpAccessChain %_ptr_UniformConstant_[0-9A-Za-z_]+ %[0-9A-Za-z_]+ (%[0-9A-Za-z_]+)
// DISASM-MATCH-CAPTURED: OpDecorate $1 NonUniform
// DISASM-MATCH-CAPTURED: OpDecorate $2 NonUniform
// Seven in all: two indices, two access chains, the loaded image and sampler, and the sampled image. Dropping
// the decoration from any loaded handle leaves fewer, so this fails.
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform[^O]*OpDecorate %[0-9A-Za-z_]+ NonUniform
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpSampledImage
// DISASM-MATCH-CAPTURED: OpDecorate $3 NonUniform
#include <metal_stdlib>
using namespace metal;

struct Bindless {
    array<texture2d<float>, 16384> textures [[id(0)]];
    array<sampler, 512> samplers [[id(16384)]];
};

struct Material {
    texture2d<float> albedo [[id(0)]];
    texture2d<float> normal [[id(1)]];
    sampler linear [[id(2)]];
    device const float4* tints [[id(3)]];
};

struct Varyings {
    float4 position [[position]];
    float2 uv;
    uint texture [[flat]];
    uint sampler [[flat]];
};

fragment float4 bindlessFragment(Varyings in [[stage_in]],
                                 constant Bindless& bindless [[buffer(0)]],
                                 constant Material& material [[buffer(1)]],
                                 constant uint& tintIndex [[buffer(2)]])
{
    float4 color = bindless.textures[in.texture].sample(bindless.samplers[in.sampler], in.uv);
    color *= material.albedo.sample(material.linear, in.uv);
    color.rgb += material.normal.sample(material.linear, in.uv).xyz * 0.5;
    return color * material.tints[tintIndex];
}
