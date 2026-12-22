// EXPECT: error written inline at the call
// mem_flags are read at the call, never evaluated.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_order_variable_flags_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    mem_flags f = mem_flags::mem_device; e = atomic_load_explicit(c, memory_order_acquire, f);
    out[0] = e;
}
