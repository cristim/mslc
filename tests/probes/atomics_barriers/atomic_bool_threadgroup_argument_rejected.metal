// EXPECT: error points at atomic_bool
// The host sizes a threadgroup argument from element_size, which MSL 2.6 does not give atomic_bool.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_bool_threadgroup_argument_rejected(threadgroup atomic_bool* f [[threadgroup(0)]])
{
    atomic_store_explicit(f, true, memory_order_relaxed);
}
