// A threadgroup array transposed in place and stored over twice, with single threads reading an element right
// before a store and writing one right after a store and a load: each load and store of the simdgroup is one step, as on Apple.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=32 seed=7 cases=3 elems=1024
kernel void k(const device float* a [[buffer(0)]], device float* o [[buffer(1)]],
	uint t [[thread_index_in_threadgroup]], uint group [[threadgroup_position_in_grid]]) {
	threadgroup float shared[128];
	for (uint i = t; i < 128; i += 32) { shared[i] = a[group * 128 + i]; }
	threadgroup_barrier(mem_flags::mem_threadgroup);
	simdgroup_float8x8 x, y;
	simdgroup_load(x, shared, 8, ulong2(0, 0), true);
	simdgroup_store(x, shared);
	simdgroup_load(y, shared, 16, ulong2(0, 0));
	simdgroup_store(x * y, shared, 12, ulong2(1, 0));
	simdgroup_store(y, shared, 12, ulong2(3, 1));
	simdgroup_load(x, shared, 10, ulong2(2, 1));
	simdgroup_store(x, shared, 8, ulong2(0, 8), true);
	if (t == 0) { shared[66] = 42.0f; }
	simdgroup_load(y, shared, 8, ulong2(0, 8));
	if (t == 5) { shared[70] = 43.0f; }
	const float before = t == 31 ? o[256 + group * 64 + 9] : 0.0f;
	simdgroup_store(y, o + 256 + group * 64);
	if (t == 31) { o[512 + group] = before; }
	if (t == 0) { o[256 + group * 64 + 3] = 44.0f; }
	threadgroup_barrier(mem_flags::mem_threadgroup);
	for (uint i = t; i < 128; i += 32) { o[group * 128 + i] = shared[i]; }
}
