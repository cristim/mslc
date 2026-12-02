// EXPECT: valid
// DISASM: OpAtomicSMax
// A threadgroup atomic_int argument: signed min and max, add of a negative value and exchange.
#include <metal_stdlib>
using namespace metal;
kernel void threadgroup_argument_atomic_int(device int* out [[buffer(0)]], constant int* in [[buffer(1)]],
                                            threadgroup atomic_int* a [[threadgroup(0)]],
                                            uint l [[thread_position_in_threadgroup]],
                                            uint g [[thread_position_in_grid]])
{
	if (l == 0) { atomic_store_explicit(a, -1000000, memory_order_relaxed); atomic_store_explicit(&a[1], 1000000, memory_order_relaxed); }
	threadgroup_barrier(mem_flags::mem_threadgroup);
	atomic_fetch_max_explicit(a, in[g], memory_order_relaxed);
	atomic_fetch_min_explicit(&a[1], in[g], memory_order_relaxed);
	threadgroup_barrier(mem_flags::mem_threadgroup);
	out[g] = atomic_load_explicit(a, memory_order_relaxed) * 2 + atomic_load_explicit(&a[1], memory_order_relaxed);
}
