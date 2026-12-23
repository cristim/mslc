// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// Each entry point of a library has its own block and its own list.
// DISASM-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 0 Offset 64
// DISASM-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 0 Offset 96
// REFLECT: "storage_mip_counts": [{ "metal_index": 0, "push_constant_offset": 64 }],
// REFLECT: "storage_mip_counts": [{ "metal_index": 0, "push_constant_offset": 96 }],
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
vertex V v(texture2d<uint, access::read_write> t [[texture(0)]]) {
  V o;
  o.p = float4(t.get_num_mip_levels());
  return o;
}
fragment float4 f(V i [[stage_in]], texture2d<uint, access::read_write> t [[texture(0)]]) {
  return float4(t.get_num_mip_levels());
}
