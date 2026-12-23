// EXPECT: valid
// Vulkan takes constant semantics, so flags held at run time order every memory mem_flags names (64|256|2048|8).
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_1(_[0-9]+)? %uint_2376(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  mem_flags f = mem_flags::mem_none;
  if (o[0] > 0) f = mem_flags::mem_threadgroup;
  threadgroup_barrier(f);
  o[t] = 1.0;
}
