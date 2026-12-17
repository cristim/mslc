// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// Metal encodes a write to an sRGB texture and Vulkan has no sRGB storage image, so a write to a float or
// half colour texture encodes red, green and blue from linear when the per-draw flags say the bound
// texture is sRGB. The curve is the sRGB transfer function; alpha is stored as it is.
// DISASM: PushConstant
// DISASM-MATCH: OpExtInst %v4float %[0-9A-Za-z_]+ Pow
// DISASM: OpImageWrite
// REFLECT: "texture_flags": { "push_constant_offset": 0, "push_constant_size": 32, "null_mask_offset": 0, "srgb_write_mask_offset": 16 }
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float, access::write> dst [[texture(2)]], uint2 g [[thread_position_in_grid]]) {
  dst.write(float4(0.5, 0.25, 0.1, 0.75), g);
}
