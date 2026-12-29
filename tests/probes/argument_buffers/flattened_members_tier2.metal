// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// A texture and a sampler member of an argument buffer are bindings of their own, a pointer member is read
// from the buffer, which is member 0 of the address block, and the
// reflection says which id each one is. Textures follow the top-level resources (here none) and the
// plain buffer after it is member 1.
// REFLECT: "encoded_length": 32, "alignment": 8, "requires": [ "buffer_memory", "resource_heap" ]
// REFLECT: "kind": "Buffer", "metal_index": 1, "descriptor": { "set": 1, "binding": 0 }, "member": 0, "param_index": 1, "name": "material"
// REFLECT-NOT: "access": "Read", "member"
// REFLECT: "kind": "ArgumentBuffer", "metal_index": 1, "param_index": 1, "name": "material", "address_space": "constant"
// REFLECT: { "name": "albedo", "kind": "Texture", "id": 0, "array_length": 1, "offset": 0, "size": 8, "descriptor": { "set": 1, "binding": 1 }, "descriptor_type": "SampledImage", "texture_access": "Sample" }
// REFLECT: { "name": "normal", "kind": "Texture", "id": 1, "array_length": 1, "offset": 8, "size": 8, "descriptor": { "set": 1, "binding": 2 }
// REFLECT: { "name": "linear", "kind": "Sampler", "id": 2, "array_length": 1, "offset": 16, "size": 8, "descriptor": { "set": 1, "binding": 3 }, "descriptor_type": "Sampler" }
// REFLECT: { "name": "tints", "kind": "Pointer", "id": 3, "array_length": 1, "offset": 24, "size": 8, "descriptor": { "set": 1, "binding": 0 }, "descriptor_type": "Address", "access": "Read" }
// REFLECT: "kind": "Buffer", "metal_index": 2, "descriptor": { "set": 1, "binding": 0 }, "member": 1
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ Binding 1
// DISASM-MATCH: OpDecorate %[0-9A-Za-z_]+ Binding 3
#include <metal_stdlib>
using namespace metal;

struct Material {
    texture2d<float> albedo [[id(0)]];
    texture2d<float> normal [[id(1)]];
    sampler linear [[id(2)]];
    device const float4* tints [[id(3)]];
};

struct Varyings {
    float4 position [[position]];
    float2 uv;
};

fragment float4 frag(Varyings in [[stage_in]],
                     constant Material& material [[buffer(1)]],
                     constant uint& tintIndex [[buffer(2)]])
{
    float4 color = material.albedo.sample(material.linear, in.uv);
    color.rgb += material.normal.sample(material.linear, in.uv).xyz * 0.5;
    return color * material.tints[tintIndex];
}
