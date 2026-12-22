// EXPECT: valid; 16 counts, 64 to 124, block of 24 members with the flag words
#include <metal_stdlib>
using namespace metal;
kernel void k(
  texture2d<float, access::write> t0 [[texture(0)]],
  texture2d<float, access::write> t1 [[texture(1)]],
  texture2d<float, access::write> t2 [[texture(2)]],
  texture2d<float, access::write> t3 [[texture(3)]],
  texture2d<float, access::write> t4 [[texture(4)]],
  texture2d<float, access::write> t5 [[texture(5)]],
  texture2d<float, access::write> t6 [[texture(6)]],
  texture2d<float, access::write> t7 [[texture(7)]],
  texture2d<float, access::write> t8 [[texture(8)]],
  texture2d<float, access::write> t9 [[texture(9)]],
  texture2d<float, access::write> t10 [[texture(10)]],
  texture2d<float, access::write> t11 [[texture(11)]],
  texture2d<float, access::write> t12 [[texture(12)]],
  texture2d<float, access::write> t13 [[texture(13)]],
  texture2d<float, access::write> t14 [[texture(14)]],
  texture2d<float, access::write> t15 [[texture(15)]],
  device uint* o [[buffer(0)]]) {
  o[15] = t15.get_num_mip_levels();
  o[14] = t14.get_num_mip_levels();
  o[13] = t13.get_num_mip_levels();
  o[12] = t12.get_num_mip_levels();
  o[11] = t11.get_num_mip_levels();
  o[10] = t10.get_num_mip_levels();
  o[9] = t9.get_num_mip_levels();
  o[8] = t8.get_num_mip_levels();
  o[7] = t7.get_num_mip_levels();
  o[6] = t6.get_num_mip_levels();
  o[5] = t5.get_num_mip_levels();
  o[4] = t4.get_num_mip_levels();
  o[3] = t3.get_num_mip_levels();
  o[2] = t2.get_num_mip_levels();
  o[1] = t1.get_num_mip_levels();
  o[0] = t0.get_num_mip_levels();
}
