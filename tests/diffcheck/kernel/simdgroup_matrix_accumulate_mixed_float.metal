// The 8 forms of simdgroup_multiply_accumulate with a float result against the Apple GPU, bit for bit: the sum is
// kept in half only when all four matrices are half, in float otherwise, and converted to float at the end.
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
	simdgroup_multiply_accumulate(fd, fx, fy, fc);
	simdgroup_store(fd, o + 0);
	simdgroup_multiply_accumulate(fd, fx, fy, hc);
	simdgroup_store(fd, o + 64);
	simdgroup_multiply_accumulate(fd, fx, hy, fc);
	simdgroup_store(fd, o + 128);
	simdgroup_multiply_accumulate(fd, fx, hy, hc);
	simdgroup_store(fd, o + 192);
	simdgroup_multiply_accumulate(fd, hx, fy, fc);
	simdgroup_store(fd, o + 256);
	simdgroup_multiply_accumulate(fd, hx, fy, hc);
	simdgroup_store(fd, o + 320);
	simdgroup_multiply_accumulate(fd, hx, hy, fc);
	simdgroup_store(fd, o + 384);
	simdgroup_multiply_accumulate(fd, hx, hy, hc);
	simdgroup_store(fd, o + 448);
}
