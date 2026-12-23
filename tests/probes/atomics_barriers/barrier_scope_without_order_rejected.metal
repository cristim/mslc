// EXPECT: error takes a memory_order enumerator as its order
// MSL Table 6.12 lists (flags, order, scope): a scope is not an order.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, thread_scope_device);
  o[t] = 1.0;
}
