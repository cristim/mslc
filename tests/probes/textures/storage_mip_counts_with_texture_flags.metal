// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// Vulkan allows one push constant block variable per entry point, so the counts are members of the block
// that holds the null and sRGB write bits: eight flag words at 0, then the count at 64.
// DISASM: OpINotEqual
// DISASM: OpImageWrite
// DISASM-CAPTURE: OpMemberDecorate (%[0-9A-Za-z_]+) 8 Offset 64
// DISASM-MATCH-CAPTURED: OpMemberDecorate $1 0 Offset 0
// DISASM-MATCH-CAPTURED: OpMemberDecorate $1 7 Offset 28
// The count is asked first, so the first load from the block is member 8.
// DISASM-CAPTURE: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ (%uint_[0-9_]+)
// DISASM-MATCH-CAPTURED: $2 = OpConstant %uint 8
// REFLECT: "texture_flags": { "push_constant_offset": 0, "push_constant_size": 32, "null_mask_offset": 0, "srgb_write_mask_offset": 16 }
// REFLECT: "storage_mip_counts": [{ "metal_index": 2, "push_constant_offset": 64 }],
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float, access::read_write> dst [[texture(2)]], texture2d<float> other [[texture(5)]],
	uint2 g [[thread_position_in_grid]]) {
  float levels = float(dst.get_num_mip_levels());
  if (!is_null_texture(other)) {
    dst.write(float4(levels), g);
  }
}
