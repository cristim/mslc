// The all-half products against the Apple GPU: multiply_accumulate, multiply, operator*, a chain and operator*=.
// Apple keeps the sum in half, one fused multiply-add per term (measured on random inputs). A Vulkan driver may
// compute a half Fma as a half multiply and a half add, as lavapipe does on a host without half arithmetic, so the
// inputs here are small integers: every product and sum is exact, whichever way it is computed.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=32 seed=1 cases=3 elems=1024
// DIFFCHECK-FLOAT-RANGE: b -2 2
kernel void k(const device half* b [[buffer(0)]], device half* oh [[buffer(1)]]) {
	simdgroup_half8x8 x, y, c, d;
	simdgroup_load(x, b);
	simdgroup_load(y, b + 64);
	simdgroup_load(c, b + 128);
	simdgroup_multiply_accumulate(d, x, y, c);
	simdgroup_store(d, oh);
	simdgroup_multiply(d, x, y);
	simdgroup_store(d, oh + 64);
	simdgroup_store(x * y, oh + 128);
	simdgroup_store(x * y * x, oh + 192);
	y *= x;
	simdgroup_store(y, oh + 256);
	simdgroup_multiply_accumulate(c, x, x, c);
	simdgroup_store(c, oh + 320);
}
