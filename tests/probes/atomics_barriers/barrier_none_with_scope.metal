// EXPECT: valid
// MSL Table 6.13: mem_none orders no memory, so no ordering bits either.
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_1(_[0-9]+)? %uint_0(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_none, memory_order_acquire, thread_scope_device);
  o[t] = 1.0;
}
