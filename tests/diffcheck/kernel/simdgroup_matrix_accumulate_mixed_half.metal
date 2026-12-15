// The 8 forms of simdgroup_multiply_accumulate with a half result against the Apple GPU, bit for bit: the sum is
// kept in half only when all four matrices are half, in float otherwise, and converted to half at the end.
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
	simdgroup_multiply_accumulate(hd, fx, fy, fc);
	simdgroup_store(hd, oh + 0);
	simdgroup_multiply_accumulate(hd, fx, fy, hc);
	simdgroup_store(hd, oh + 64);
	simdgroup_multiply_accumulate(hd, fx, hy, fc);
	simdgroup_store(hd, oh + 128);
	simdgroup_multiply_accumulate(hd, fx, hy, hc);
	simdgroup_store(hd, oh + 192);
	simdgroup_multiply_accumulate(hd, hx, fy, fc);
	simdgroup_store(hd, oh + 256);
	simdgroup_multiply_accumulate(hd, hx, fy, hc);
	simdgroup_store(hd, oh + 320);
	simdgroup_multiply_accumulate(hd, hx, hy, fc);
	simdgroup_store(hd, oh + 384);
	simdgroup_multiply_accumulate(hd, hx, hy, hc);
	simdgroup_store(hd, oh + 448);
}
