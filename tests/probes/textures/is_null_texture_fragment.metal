// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// is_null_texture reads one bit of the per-draw texture flags, a push constant block the host fills.
// A fragment function's block follows the 32 bytes reserved for the vertex stage.
// DISASM: PushConstant
// DISASM: OpINotEqual
// DISASM-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 0 Offset 32
// REFLECT: "texture_flags": { "push_constant_offset": 32, "push_constant_size": 32, "null_mask_offset": 32, "srgb_write_mask_offset": 48 }
#include <metal_stdlib>
using namespace metal;
constexpr sampler s(filter::linear);
fragment float4 f(texture2d<float> base [[texture(0)]], texture2d<float> normals [[texture(70)]],
	float4 p [[position]]) {
  float2 uv = p.xy;
  float4 colour = base.sample(s, uv);
  if (!is_null_texture(normals)) {
    colour += normals.sample(s, uv);
  }
  return colour;
}
