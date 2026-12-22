// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// MSL 6.13: get_num_mip_levels() answers for every access. With storage mip counts, a write or read_write
// texture's count is a uint the host pushes, from byte 64, in ascending Metal index order whatever order the
// source asks in. Integer textures need no flags, so the block holds the counts only and the reflection has
// no "texture_flags". A texture asked twice, here also through a local, has one count.
// DISASM-NOT: OpImageQueryLevels
// DISASM-CAPTURE: OpMemberDecorate (%[0-9A-Za-z_]+) 0 Offset 64
// DISASM-MATCH-CAPTURED: OpMemberDecorate $1 1 Offset 68
// DISASM-NO-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 2 Offset 72
// The first query, of index 3, loads the second member.
// DISASM-CAPTURE: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ (%uint_[0-9_]+)
// DISASM-MATCH-CAPTURED: $2 = OpConstant %uint 1
// REFLECT: "storage_mip_counts": [{ "metal_index": 1, "push_constant_offset": 64 }, { "metal_index": 3, "push_constant_offset": 68 }],
// REFLECT-NOT: texture_flags
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<uint, access::write> a [[texture(3)]], texture3d<uint, access::read_write> b [[texture(1)]],
	device uint* out [[buffer(0)]]) {
  texture3d<uint, access::read_write> c = b;
  out[0] = a.get_num_mip_levels();
  out[1] = b.get_num_mip_levels() + c.get_num_mip_levels();
}
