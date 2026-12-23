// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error on more than 8 write or read_write textures
// FLAG: --storage-mip-counts
// Vulkan guarantees 128 bytes of push constants, which leaves a vertex function room for 8 counts.
#include <metal_stdlib>
using namespace metal;
vertex float4 v(
  texture2d<uint, access::read_write> t0 [[texture(0)]],
  texture2d<uint, access::read_write> t1 [[texture(1)]],
  texture2d<uint, access::read_write> t2 [[texture(2)]],
  texture2d<uint, access::read_write> t3 [[texture(3)]],
  texture2d<uint, access::read_write> t4 [[texture(4)]],
  texture2d<uint, access::read_write> t5 [[texture(5)]],
  texture2d<uint, access::read_write> t6 [[texture(6)]],
  texture2d<uint, access::read_write> t7 [[texture(7)]],
  texture2d<uint, access::read_write> t8 [[texture(8)]]) {
  uint n = 0;
  n += t0.get_num_mip_levels();
  n += t1.get_num_mip_levels();
  n += t2.get_num_mip_levels();
  n += t3.get_num_mip_levels();
  n += t4.get_num_mip_levels();
  n += t5.get_num_mip_levels();
  n += t6.get_num_mip_levels();
  n += t7.get_num_mip_levels();
  n += t8.get_num_mip_levels();
  return float4(float(n));
}
