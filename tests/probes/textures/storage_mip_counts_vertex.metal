// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// A vertex function's counts are in bytes 64 to 95.
// DISASM-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 0 Offset 64
// REFLECT: "storage_mip_counts": [{ "metal_index": 0, "push_constant_offset": 64 }],
#include <metal_stdlib>
using namespace metal;
vertex float4 v(texture2d<uint, access::read_write> t [[texture(0)]]) {
  return float4(float(t.get_num_mip_levels()));
}
