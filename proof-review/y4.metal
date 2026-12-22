// EXPECT valid : 1 and 2 byte elements, stores; every vector access is Aligned 1 (c2, c3, c4) or 2 (s3, h3)
#include <metal_stdlib>
using namespace metal;
kernel void y4(device packed_char2& c2 [[buffer(0)]], device packed_uchar3& c3 [[buffer(1)]], device packed_uchar4& c4 [[buffer(2)]],
	device packed_short3& s3 [[buffer(3)]], device packed_half3& h3 [[buffer(4)]], uint i [[thread_position_in_grid]])
{
	c2 = char2(c3.xy);
	c3.zy = uchar2(1);
	c3[i % 3u] = c4[i & 3u];
	c4 = c4.wzyx;
	s3 = short3(c3);
	h3 = half3(s3);
	h3 += 1.0h;
}
