// EXPECT: error points at a const one
// Apple has no atomic_fetch_add_explicit for a pointer to const atomic_uint.
#include <metal_stdlib>
using namespace metal;
kernel void threadgroup_argument_atomic_const_rejected(threadgroup const atomic_uint* a [[threadgroup(0)]])
{
	atomic_fetch_add_explicit(a, 1u, memory_order_relaxed);
}
