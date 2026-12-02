#include <metal_stdlib>
using namespace metal;
// RUN: grid=16 local=8 seed=1 cases=1
// DIFFCHECK-ULP: f 0
// DIFFCHECK-ULP: h 0
// Steps from a zero and across denormals, bit for bit: nextafter(0x00000001, +inf) is 0x00000002, a step
// from +-0 goes to the smallest denormal with the sign of y, and the float and half denormal edges.
kernel void k(device float* f [[buffer(0)]], device half* h [[buffer(1)]], uint i [[thread_position_in_grid]]) {
	const uint xb[16] = {0x00000000u, 0x80000000u, 0x00000001u, 0x80000001u, 0x00000002u, 0x007fffffu, 0x00800000u, 0x80800000u,
		0x00000000u, 0x80000000u, 0x00000001u, 0x7f7fffffu, 0x7f800000u, 0xff7fffffu, 0x00000005u, 0x00000001u};
	const uint yb[16] = {0x3f800000u, 0x3f800000u, 0x7f800000u, 0xff800000u, 0x00000000u, 0x7f800000u, 0x00000000u, 0xff800000u,
		0xbf800000u, 0xbf800000u, 0x80000000u, 0x7f800000u, 0x00000000u, 0xff800000u, 0x00000001u, 0x00000001u};
	f[i] = nextafter(as_type<float>(xb[i]), as_type<float>(yb[i]));
	const ushort hx[16] = {0x0000, 0x8000, 0x0001, 0x8001, 0x0002, 0x03ff, 0x0400, 0x8400, 0x0000, 0x8000, 0x0001, 0x7bff, 0x7c00, 0xfbff, 0x0005, 0x0001};
	const ushort hy[16] = {0x3c00, 0x3c00, 0x7c00, 0xfc00, 0x0000, 0x7c00, 0x0000, 0xfc00, 0xbc00, 0xbc00, 0x8000, 0x7c00, 0x0000, 0xfc00, 0x0001, 0x0001};
	h[i] = nextafter(as_type<half>(hx[i]), as_type<half>(hy[i]));
}
