// EXPECT: valid
// atomic_load_explicit through a const threadgroup Counter* is accepted, as in Apple.
#include <metal_stdlib>
using namespace metal;
struct Counter { atomic_uint n; };
kernel void pointer_local_threadgroup_const_atomic_load(
    device uint* out [[buffer(0)]],
    uint l [[thread_position_in_threadgroup]])
{
    threadgroup Counter tile[4];
    threadgroup_barrier(mem_flags::mem_threadgroup);
    const threadgroup Counter* cp = &tile[l % 4];
    out[l] = atomic_load_explicit(&cp->n, memory_order_relaxed);
}
