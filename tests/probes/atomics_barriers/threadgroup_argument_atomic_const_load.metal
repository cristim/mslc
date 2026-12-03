// EXPECT: valid
// atomic_load_explicit takes a pointer to const atomic (MSL spec 6.16.4.2); only the writes are refused.
#include <metal_stdlib>
using namespace metal;
kernel void threadgroup_argument_atomic_const_load(device uint* out [[buffer(0)]],
                                                   threadgroup const atomic_uint* a [[threadgroup(0)]],
                                                   uint g [[thread_position_in_grid]])
{
	out[g] = atomic_load_explicit(a, memory_order_relaxed);
}
