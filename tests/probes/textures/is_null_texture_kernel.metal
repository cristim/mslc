// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// A compute function's block starts at offset 0, and the same block serves a texture written for sRGB.
// DISASM-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 0 Offset 0
// REFLECT: "texture_flags": { "push_constant_offset": 0, "push_constant_size": 32, "null_mask_offset": 0, "srgb_write_mask_offset": 16 }
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> in [[texture(5)]], device float* out [[buffer(0)]]) {
  out[0] = is_null_texture(in) ? 1.0 : 0.0;
}
