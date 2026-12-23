// EXPECT: valid
// An array of 128 textures takes the whole table.
// REFLECT: { "kind": "TextureArray", "array_length": 128, "metal_index": 0,
// DISASM-MATCH: OpTypeArray %[0-9A-Za-z_]+ %uint_128
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], array<texture2d<float>, 128> t, uint g [[thread_position_in_grid]]) {
    o[0] = is_null_texture(t[g % t.size()]) ? 0.0 : t[127].read(uint2(0)).x;
}
