// EXPECT: valid
// MSL 2.12.1: an array of writable textures. A colour write through it encodes for sRGB as through one texture,
// reading the bit of the element's Metal index, and is_null_texture reads it too.
// REFLECT: { "kind": "TextureArray", "array_length": 4, "metal_index": 30, "descriptor": { "set": 0, "binding": 1 }, "texture_access": "Write", "param_index": 1, "name": "t" }
// REFLECT: "texture_flags": { "push_constant_offset": 0, "push_constant_size": 32, "null_mask_offset": 0, "srgb_write_mask_offset": 16 }
// DISASM: OpCapability StorageImageArrayDynamicIndexing
// DISASM: OpCapability StorageImageArrayNonUniformIndexing
// DISASM: OpVectorExtractDynamic
// DISASM: OpShiftLeftLogical
// DISASM-MATCH: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ %uint_4
// DISASM-MATCH: OpIAdd %uint %[0-9A-Za-z_]+ %uint_30
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float, access::write>, 4> t [[texture(30)]],
              uint g [[thread_position_in_grid]]) {
    for (uint i = 0; i < t.size(); i++) {
        if (!is_null_texture(t[i])) t[i].write(float4(1), uint2(g, 0));
    }
    o[g] = 1;
}
