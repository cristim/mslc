// Scalar bfloat (MSL 2.24): float to bfloat rounds to nearest even, and a sum of two bfloats rounds once. The
// table holds ties both ways, their neighbours, bfloat and float subnormals, the largest finite values, one that
// rounds up to infinity, infinities and NaNs (one with its payload only in the low bits). Bits are written; a NaN
// is written as 0x7fc0, its payload being the driver's.
// RUN: grid=64 local=8 seed=1 cases=1
#include <metal_stdlib>
using namespace metal;

ushort raw_bits(bfloat x) {
	return x != x ? ushort(0x7fc0) : as_type<ushort>(x);
}

kernel void k(device ushort* converted [[buffer(0)]], device ushort* sums [[buffer(1)]],
	device ushort* squares [[buffer(2)]], device float* widened [[buffer(3)]], device const uint* offset [[buffer(4)]], device ushort* scaled [[buffer(5)]],
	uint i [[thread_position_in_grid]]) {
	const uint table[16] = {
		0x3f800000u, 0x3f808000u, 0x3f818000u, 0x3f808001u, 0xbf817fffu, 0x00000000u, 0x80000000u, 0x00018000u,
		0x007f8000u, 0x7f7f0000u, 0x7f7f7fffu, 0x7f7f8000u, 0xff800000u, 0x7f800001u, 0x7fc00000u, 0x40490fdbu,
	};
	// offset is read so the compiler cannot fold the conversions; it is multiplied away.
	uint at = i + offset[i] * 0u;
	bfloat x = bfloat(as_type<float>(table[at % 16u]));
	bfloat y = bfloat(as_type<float>(table[(at + at / 16u + 1u) % 16u]));
	converted[i] = raw_bits(x);
	sums[i] = raw_bits(x + y);
	squares[i] = raw_bits(x * x);
	widened[i] = x != x ? 0.0f : float(x);
	// 257 is 256 as a bfloat, before the product.
	scaled[i] = raw_bits(x * int(257u + offset[i] * 0u));
}
