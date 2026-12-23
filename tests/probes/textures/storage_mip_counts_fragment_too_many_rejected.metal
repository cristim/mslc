// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error on more than 8 write or read_write textures
// FLAG: --storage-mip-counts
// A fragment function has bytes 96 to 127 for counts.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(
  texture2d<uint, access::read_write> t0 [[texture(0)]],
  texture2d<uint, access::read_write> t1 [[texture(1)]],
  texture2d<uint, access::read_write> t2 [[texture(2)]],
  texture2d<uint, access::read_write> t3 [[texture(3)]],
  texture2d<uint, access::read_write> t4 [[texture(4)]],
  texture2d<uint, access::read_write> t5 [[texture(5)]],
  texture2d<uint, access::read_write> t6 [[texture(6)]],
  texture2d<uint, access::read_write> t7 [[texture(7)]],
  texture2d<uint, access::read_write> t8 [[texture(8)]]) {
  return float4(float(t8.get_num_mip_levels() + t7.get_num_mip_levels() + t6.get_num_mip_levels() + t5.get_num_mip_levels() + t4.get_num_mip_levels() + t3.get_num_mip_levels() + t2.get_num_mip_levels() + t1.get_num_mip_levels() + t0.get_num_mip_levels()));
}
