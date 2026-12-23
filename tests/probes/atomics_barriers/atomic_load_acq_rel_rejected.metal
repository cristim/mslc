// EXPECT: error takes memory_order_relaxed or memory_order_acquire
// MSL 6.16.1, Table 6.26: release is an operation of a store.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_load_acq_rel_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    e = atomic_load_explicit(c, memory_order_acq_rel);
    out[0] = e;
}
