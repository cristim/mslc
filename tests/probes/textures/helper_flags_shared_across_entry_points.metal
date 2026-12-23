// EXPECT: valid
// cristim/mslc#514: a helper that reads a texture's flags reads them from the push constants of the entry point
// that reaches it, so each entry point has its own copy, in one stage or in two.
// REFLECT: "texture_flags": { "push_constant_offset": 32, "push_constant_size": 32, "null_mask_offset": 32, "srgb_write_mask_offset": 48 }
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_1[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_3[^0-9]
// DISASM-MATCH: OpFunctionCall %void %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %uint_4[^0-9]
#include <metal_stdlib>
using namespace metal;
void put(texture2d<float, access::write> t) { t.write(float4(0.5), uint2(0)); }
kernel void first(texture2d<float, access::write> a [[texture(1)]]) { put(a); }
kernel void second(texture2d<float, access::write> a [[texture(4)]]) { put(a); }
fragment void third(texture2d<float, access::write> b [[texture(3)]]) { put(b); }
