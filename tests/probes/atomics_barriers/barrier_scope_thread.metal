// EXPECT: valid
// MSL 6.16.2: Invocation scope, where Vulkan allows no memory semantics.
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_4(_[0-9]+)? %uint_0(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, memory_order_acq_rel, metal::thread_scope::thread_scope_thread);
  o[t] = 1.0;
}
