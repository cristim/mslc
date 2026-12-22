// bfloat vectors (MSL 2.24, 3.1): each lane of a constructor, a sum, a product, a negated swizzle and a select by a
// bool3 rounds as the scalar does. The table is bfloat_convert_add's. The lane written depends on the thread, read
// by a run-time index. Bits are written; a NaN is written as 0x7fc0, its payload being the driver's.
// RUN: grid=64 local=8 seed=1 cases=1
#include <metal_stdlib>
using namespace metal;

ushort raw_bits(bfloat x) {
	return x != x ? ushort(0x7fc0) : as_type<ushort>(x);
}

kernel void k(device ushort* sums [[buffer(0)]], device ushort* products [[buffer(1)]],
	device ushort* shuffled [[buffer(2)]], device ushort* chosen [[buffer(3)]], device float* widened [[buffer(4)]],
	device const uint* offset [[buffer(5)]], uint i [[thread_position_in_grid]]) {
	const uint table[16] = {
		0x3f800000u, 0x3f808000u, 0x3f818000u, 0x3f808001u, 0xbf817fffu, 0x00000000u, 0x80000000u, 0x00018000u,
		0x007f8000u, 0x7f7f0000u, 0x7f7f7fffu, 0x7f7f8000u, 0xff800000u, 0x7f800001u, 0x7fc00000u, 0x40490fdbu,
	};
	// offset is read so the compiler cannot fold the conversions; it is multiplied away.
	uint at = i + offset[i] * 0u;
	bfloat3 x = bfloat3(as_type<float>(table[at % 16u]), as_type<float>(table[(at + 5u) % 16u]),
		as_type<float>(table[(at + 11u) % 16u]));
	bfloat3 y = bfloat3(float3(as_type<float>(table[(at + at / 16u + 1u) % 16u]),
		as_type<float>(table[(at + 2u) % 16u]), as_type<float>(table[(at + 7u) % 16u])));
	uint lane = at % 3u;
	bfloat3 sum = x + y;
	bfloat3 product = x * y;
	bfloat3 turned = -x.zxy;
	bfloat3 picked = select(x, y, x < y);
	float3 wide = float3(x);
	sums[i] = raw_bits(sum[lane]);
	products[i] = raw_bits(product[lane]);
	shuffled[i] = raw_bits(turned[lane]);
	chosen[i] = raw_bits(picked[lane]);
	widened[i] = wide[lane] != wide[lane] ? 0.0f : wide[lane];
}
