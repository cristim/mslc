// EXPECT: valid
// RUN: grid=64 local=8 cases=2
// DISASM: OpAtomicIAdd
// A kernel's threadgroup atomic_uint pointer argument: the pointer itself names element 0 and &p[i] names
// element i. Every thread adds to element 0 and its own slot, then reads both back after a barrier.
#include <metal_stdlib>
using namespace metal;
kernel void threadgroup_argument_atomic(device uint* out [[buffer(0)]],
                                        threadgroup atomic_uint* counts [[threadgroup(0)]],
                                        uint l [[thread_position_in_threadgroup]],
                                        uint g [[thread_position_in_grid]])
{
	atomic_store_explicit(&counts[l], 0u, memory_order_relaxed);
	threadgroup_barrier(mem_flags::mem_threadgroup);
	atomic_fetch_add_explicit(counts, 1u, memory_order_relaxed);
	atomic_fetch_add_explicit(&counts[l], l, memory_order_relaxed);
	threadgroup_barrier(mem_flags::mem_threadgroup);
	out[g] = atomic_load_explicit(counts, memory_order_relaxed) + atomic_load_explicit(&counts[l], memory_order_relaxed);
}
