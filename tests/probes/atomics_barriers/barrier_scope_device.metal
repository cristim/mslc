// EXPECT: valid
// MSL 6.10.1: execution stays Workgroup, the memory scope is the argument; seq_cst is AcquireRelease.
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_1(_[0-9]+)? %uint_264(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, memory_order_seq_cst, thread_scope_device);
  o[t] = 1.0;
}
