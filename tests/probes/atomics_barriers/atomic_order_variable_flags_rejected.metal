// EXPECT: error a cast between mem_flags and another type is not lowered
// mem_flags has no integer values in the specification, so none is made from one.
#include <metal_stdlib>
using namespace metal;
kernel void atomic_order_variable_flags_rejected(device atomic_uint* c [[buffer(0)]], device uint* out [[buffer(1)]])
{
    uint e = 0u;
    e = atomic_load_explicit(c, memory_order_acquire, mem_flags(1));
    out[0] = e;
}
