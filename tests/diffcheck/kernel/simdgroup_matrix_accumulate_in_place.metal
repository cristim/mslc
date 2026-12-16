// C += A * B in place, eight times over: simdgroup_load of memory that the same simdgroup then stores to. A
// simdgroup's load is complete before its store on Apple, so every round reads what the round before wrote and
// nothing later. Two threadgroups of one simdgroup each, with their own block of c.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=32 seed=3 cases=4 elems=2048
kernel void k(const device float* a [[buffer(0)]], device float* c [[buffer(1)]],
	uint group [[threadgroup_position_in_grid]]) {
	device float* block = c + group * 64;
	for (uint round = 0; round < 8; ++round) {
		simdgroup_float8x8 x, y, sum;
		simdgroup_load(x, a + round * 64, 8, ulong2(0, 0), (round & 1) != 0);
		simdgroup_load(y, a + 512 + group * 64);
		simdgroup_load(sum, block);
		simdgroup_multiply_accumulate(sum, x, make_filled_simdgroup_matrix<float, 8>(0.125f) * y, sum);
		simdgroup_store(sum, block);
	}
}
