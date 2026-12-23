// EXPECT: error memory_order_acquire as its failure order
// MSL 6.16 takes C++17's atomics: a failed exchange only loads.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_compare_exchange_failure_release_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    atomic_compare_exchange_weak_explicit(c, &e, 1u, memory_order_acq_rel, memory_order_release);
    out[0] = e;
}
