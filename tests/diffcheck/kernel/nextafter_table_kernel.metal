#include <metal_stdlib>
using namespace metal;
// RUN: grid=256 local=16 seed=1 cases=1
// DIFFCHECK-ULP: f 0
// DIFFCHECK-ULP: h 0
// Every pair of 16 special values (zeros, denormals, smallest normal, max, infinities, NaN, both signs),
// bit for bit: x == y, both zero, direction on denormals, and a NaN in either operand.
kernel void k(device float* f [[buffer(0)]], device half* h [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	const uint fb[16] = {0x00000000u, 0x80000000u, 0x00000001u, 0x80000001u, 0x00000002u, 0x007fffffu, 0x00800000u, 0x80800000u,
		0x3f800000u, 0xbf800000u, 0x7f7fffffu, 0xff7fffffu, 0x7f800000u, 0xff800000u, 0x7fc00000u, 0xffc00000u};
	const ushort hb[16] = {0x0000, 0x8000, 0x0001, 0x8001, 0x0002, 0x03ff, 0x0400, 0x8400,
		0x3c00, 0xbc00, 0x7bff, 0xfbff, 0x7c00, 0xfc00, 0x7e00, 0xfe00};
	f[i] = nextafter(as_type<float>(fb[i / 16]), as_type<float>(fb[i % 16]));
	h[i] = nextafter(as_type<half>(hb[i / 16]), as_type<half>(hb[i % 16]));
}
