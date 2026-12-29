// Copyright (C) 2026 Lubos Dolezel
// FLAG: --argument-buffers-tier2
// EXPECT: valid
// MSL 2.13's Material. Ids, offsets, length 160 and alignment 16 are those MTLArgumentEncoder gives: the three
// structs are 32 bytes apart from 48 and take ids 4 to 9, and constants is at 144 with ids 20 to 23.
// REFLECT: "encoded_length": 160, "alignment": 16, "requires": [ "buffer_memory", "resource_heap" ]
// REFLECT: { "name": "diffuse", "kind": "Data", "id": 0, "array_length": 1, "offset": 0, "size": 16, "type": "float4" }
// REFLECT: { "name": "texs1", "kind": "Texture", "id": 1, "array_length": 3, "offset": 16, "size": 24,
// REFLECT: { "name": "materials[0].tex", "kind": "Texture", "id": 4, "array_length": 1, "offset": 48, "size": 8,
// REFLECT: { "name": "materials[0].uv", "kind": "Data", "id": 5, "array_length": 1, "offset": 64, "size": 16, "type": "float4" }
// REFLECT: { "name": "materials[1].tex", "kind": "Texture", "id": 6, "array_length": 1, "offset": 80, "size": 8,
// REFLECT: { "name": "materials[1].uv", "kind": "Data", "id": 7, "array_length": 1, "offset": 96, "size": 16, "type": "float4" }
// REFLECT: { "name": "materials[2].tex", "kind": "Texture", "id": 8, "array_length": 1, "offset": 112, "size": 8,
// REFLECT: { "name": "materials[2].uv", "kind": "Data", "id": 9, "array_length": 1, "offset": 128, "size": 16, "type": "float4" }
// REFLECT: { "name": "constants", "kind": "Data", "id": 20, "array_length": 4, "offset": 144, "size": 16, "type": "int", "array_stride": 4 }
// DISASM-MATCH: OpDecorate %_arr__struct_[0-9A-Za-z_]+ ArrayStride 32[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 2 Offset 48[^0-9]
// DISASM-MATCH: OpMemberDecorate %_struct_[0-9]+ 3 Offset 144[^0-9]
#include <metal_stdlib>
using namespace metal;
struct MaterialTexture { texture2d<float> tex; float4 uv; };
struct Material {
    float4 diffuse;
    array<texture2d<float>, 3> texs1;
    MaterialTexture materials[3];
    int constants [[id(20)]] [4];
};
constant constexpr int kSecond = 1;
kernel void k(constant Material &m [[buffer(0)]], device float4 *o [[buffer(1)]], uint i [[thread_position_in_grid]]) {
    o[0] = m.diffuse + m.texs1[i].read(uint2(0)) + m.materials[kSecond].uv + float(m.constants[i])
        + m.materials[2].tex.read(uint2(m.materials[i].uv.xy));
}
