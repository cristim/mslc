// EXPECT: valid
// A const local folds, joined with |.
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_2(_[0-9]+)? %uint_264(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  const mem_flags f = mem_flags::mem_threadgroup;
  threadgroup_barrier(f | mem_flags::mem_none);
  o[t] = 1.0;
}
