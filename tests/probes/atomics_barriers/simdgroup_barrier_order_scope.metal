// EXPECT: valid
// MSL 6.10.1: Subgroup execution, the Workgroup scope asked for, release (4) on buffers (64).
// DISASM-MATCH: OpControlBarrier %uint_3(_[0-9]+)? %uint_2(_[0-9]+)? %uint_68(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  simdgroup_barrier(mem_flags::mem_device, memory_order_release, thread_scope_threadgroup);
  o[t] = 1.0;
}
