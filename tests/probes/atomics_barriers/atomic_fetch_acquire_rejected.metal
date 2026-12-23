// EXPECT: error atomic_fetch_add_explicit takes memory_order_relaxed
// MSL 6.16.4.5: the only order of a fetch function is relaxed.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_fetch_acquire_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    e = atomic_fetch_add_explicit(c, 1u, memory_order_acquire);
    out[0] = e;
}
