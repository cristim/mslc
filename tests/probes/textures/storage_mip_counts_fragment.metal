// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// A fragment function's counts are in bytes 96 to 127, and its flags stay at 32.
// DISASM-CAPTURE: OpMemberDecorate (%[0-9A-Za-z_]+) 8 Offset 96
// DISASM-MATCH-CAPTURED: OpMemberDecorate $1 0 Offset 32
// DISASM-MATCH-CAPTURED: OpMemberDecorate $1 9 Offset 100
// REFLECT: "texture_flags": { "push_constant_offset": 32,
// REFLECT: "storage_mip_counts": [{ "metal_index": 0, "push_constant_offset": 96 }, { "metal_index": 1, "push_constant_offset": 100 }],
#include <metal_stdlib>
using namespace metal;
fragment float4 f(texture2d<float, access::read_write> a [[texture(0)]],
	texturecube<float, access::write> b [[texture(1)]]) {
  return float4(float(a.get_num_mip_levels()), float(b.get_num_mip_levels()), 0, 1);
}
