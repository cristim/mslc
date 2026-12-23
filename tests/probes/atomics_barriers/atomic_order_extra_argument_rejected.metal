// EXPECT: error atomic_load_explicit takes 2 arguments
// MSL 6.16.4.2: the pointer, the order and optionally the mem_flags.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_order_extra_argument_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    e = atomic_load_explicit(c, memory_order_acquire, mem_flags::mem_device, 1u);
    out[0] = e;
}
