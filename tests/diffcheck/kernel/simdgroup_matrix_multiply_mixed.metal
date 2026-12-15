// The 8 half and float forms of simdgroup_multiply and the mixed operator* and operator*= against the Apple GPU,
// bit for bit. a * b has the type of a; the sum is kept in float unless every matrix is half.
// One threadgroup is one whole simdgroup of 32.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=32 seed=1 cases=3 elems=2048
kernel void k(const device float* a [[buffer(0)]], const device half* b [[buffer(1)]], device float* o [[buffer(2)]],
	device half* oh [[buffer(3)]]) {
	simdgroup_float8x8 fx, fy, fc, fd;
	simdgroup_half8x8 hx, hy, hc, hd;
	simdgroup_load(fx, a);
	simdgroup_load(fy, a + 64);
	simdgroup_load(fc, a + 128);
	simdgroup_load(hx, b);
	simdgroup_load(hy, b + 64);
	simdgroup_load(hc, b + 128);
	simdgroup_multiply(fd, fx, fy);
	simdgroup_store(fd, o + 0);
	simdgroup_multiply(fd, fx, hy);
	simdgroup_store(fd, o + 64);
	simdgroup_multiply(fd, hx, fy);
	simdgroup_store(fd, o + 128);
	simdgroup_multiply(fd, hx, hy);
	simdgroup_store(fd, o + 192);
	simdgroup_multiply(hd, fx, fy);
	simdgroup_store(hd, oh + 256);
	simdgroup_multiply(hd, fx, hy);
	simdgroup_store(hd, oh + 320);
	simdgroup_multiply(hd, hx, fy);
	simdgroup_store(hd, oh + 384);
	simdgroup_multiply(hd, hx, hy);
	simdgroup_store(hd, oh + 448);
	simdgroup_store(fx * hy, o + 512);
	simdgroup_store(hx * fy, oh + 576);
	simdgroup_store(hx * hy * hx, oh + 640);
	fx *= hy;
	hx *= fy;
	hy *= hy;
	simdgroup_store(fx, o + 704);
	simdgroup_store(hx, oh + 768);
	simdgroup_store(hy, oh + 832);
}
