// EXPECT: error takes memory_order_relaxed or memory_order_release
// MSL 6.16.1, Table 6.26: acquire is an operation of a load.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_store_acq_rel_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    atomic_store_explicit(c, 1u, memory_order_acq_rel);
    out[0] = e;
}
