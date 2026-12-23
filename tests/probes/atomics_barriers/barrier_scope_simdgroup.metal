// EXPECT: valid
// MSL 6.10.1: a scope narrower than the group, over device memory.
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_3(_[0-9]+)? %uint_72(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_device, memory_order_acq_rel, thread_scope_simdgroup);
  o[t] = 1.0;
}
