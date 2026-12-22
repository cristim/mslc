// EXPECT: error takes the mem_flags, and optionally a memory_order and then a thread_scope
// MSL Table 6.12 has no fourth argument.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, memory_order_acquire, thread_scope_device, 0);
  o[t] = 1.0;
}
