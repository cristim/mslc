// EXPECT: error is an array of atomic_bool
// atomic_bool is held in a uint, and is not an atomic_uint (MSL 2.6).
#include <metal_stdlib>
using namespace metal;
void put(threadgroup atomic_uint* p) { atomic_store_explicit(p, 9u, memory_order_relaxed); }
kernel void atomic_bool_helper_uint_rejected(uint l [[thread_index_in_threadgroup]])
{
    threadgroup atomic_bool flags[4];
    put(flags);
}
