// EXPECT: error only atomic_load_explicit reads it
// Mutating an atomic member through a const threadgroup Counter* is rejected, as in Apple.
#include <metal_stdlib>
using namespace metal;
struct Counter { atomic_uint n; };
kernel void pointer_local_threadgroup_const_atomic_rejected(
    device uint* out [[buffer(0)]],
    uint l [[thread_position_in_threadgroup]])
{
    threadgroup Counter tile[4];
    const threadgroup Counter* cp = &tile[l % 4];
    out[l] = atomic_fetch_add_explicit(&cp->n, 1u, memory_order_relaxed);
}
