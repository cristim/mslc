// EXPECT: valid
// The threadgroup overloads of load and store take a threadgroup local array.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* a [[buffer(0)]], device float* o [[buffer(1)]]) {
	threadgroup float shared[64];
	simdgroup_float8x8 m;
	simdgroup_load(m, a);
	simdgroup_store(m, shared);
	threadgroup_barrier(mem_flags::mem_threadgroup);
	simdgroup_load(m, shared);
	simdgroup_store(m, o);
}
