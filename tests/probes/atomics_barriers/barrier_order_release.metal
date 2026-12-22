// EXPECT: valid
// MSL 6.10.1: release (4) on workgroup memory (256).
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_2(_[0-9]+)? %uint_260(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, memory_order::memory_order_release);
  o[t] = 1.0;
}
