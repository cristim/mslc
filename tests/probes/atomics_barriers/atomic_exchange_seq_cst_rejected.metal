// EXPECT: error memory_order_seq_cst is refused because Vulkan disallows
// Vulkan has no SequentiallyConsistent semantics.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_exchange_seq_cst_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    e = atomic_exchange_explicit(c, 1u, memory_order_seq_cst);
    out[0] = e;
}
