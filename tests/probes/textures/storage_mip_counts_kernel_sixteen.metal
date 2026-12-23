// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// FLAG: --storage-mip-counts
// A kernel has bytes 64 to 127, so 16 counts. The first query, of index 15, loads the last member.
// DISASM-MATCH: OpMemberDecorate %[0-9A-Za-z_]+ 15 Offset 124
// DISASM-CAPTURE: OpAccessChain %_ptr_PushConstant_uint %[0-9A-Za-z_]+ (%uint_[0-9_]+)
// DISASM-MATCH-CAPTURED: $1 = OpConstant %uint 15
// REFLECT: { "metal_index": 15, "push_constant_offset": 124 }],
#include <metal_stdlib>
using namespace metal;
kernel void k(
  texture2d<uint, access::read_write> t0 [[texture(0)]],
  texture2d<uint, access::read_write> t1 [[texture(1)]],
  texture2d<uint, access::read_write> t2 [[texture(2)]],
  texture2d<uint, access::read_write> t3 [[texture(3)]],
  texture2d<uint, access::read_write> t4 [[texture(4)]],
  texture2d<uint, access::read_write> t5 [[texture(5)]],
  texture2d<uint, access::read_write> t6 [[texture(6)]],
  texture2d<uint, access::read_write> t7 [[texture(7)]],
  texture2d<uint, access::read_write> t8 [[texture(8)]],
  texture2d<uint, access::read_write> t9 [[texture(9)]],
  texture2d<uint, access::read_write> t10 [[texture(10)]],
  texture2d<uint, access::read_write> t11 [[texture(11)]],
  texture2d<uint, access::read_write> t12 [[texture(12)]],
  texture2d<uint, access::read_write> t13 [[texture(13)]],
  texture2d<uint, access::read_write> t14 [[texture(14)]],
  texture2d<uint, access::read_write> t15 [[texture(15)]],
  device uint* out [[buffer(0)]]) {
  out[0] = t15.get_num_mip_levels() + t14.get_num_mip_levels() + t13.get_num_mip_levels() + t12.get_num_mip_levels() + t11.get_num_mip_levels() + t10.get_num_mip_levels() + t9.get_num_mip_levels() + t8.get_num_mip_levels() + t7.get_num_mip_levels() + t6.get_num_mip_levels() + t5.get_num_mip_levels() + t4.get_num_mip_levels() + t3.get_num_mip_levels() + t2.get_num_mip_levels() + t1.get_num_mip_levels() + t0.get_num_mip_levels();
}
