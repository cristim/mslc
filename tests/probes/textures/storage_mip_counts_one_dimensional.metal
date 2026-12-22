// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// MSL 6.13.1 and 6.13.2: get_num_mip_levels() of a 1D texture or 1D texture array always returns 0, so
// there is no count for the host to give.
// DISASM-MATCH: OpStore %[0-9A-Za-z_]+ %uint_0
// DISASM-NOT: PushConstant
// DISASM-NOT: OpImageQueryLevels
// REFLECT-NOT: storage_mip_counts
#include <metal_stdlib>
using namespace metal;
kernel void k(texture1d<uint, access::write> a [[texture(0)]], texture1d_array<uint, access::read_write> b [[texture(1)]],
	device uint* o [[buffer(0)]]) {
  o[0] = a.get_num_mip_levels();
  o[1] = b.get_num_mip_levels();
}
