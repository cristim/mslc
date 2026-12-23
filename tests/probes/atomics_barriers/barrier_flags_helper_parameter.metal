// EXPECT: valid
// A helper parameter is a run-time value: the union, with the order asked for (acquire, 2).
// DISASM-MATCH: OpControlBarrier %uint_2(_[0-9]+)? %uint_1(_[0-9]+)? %uint_2370(_[0-9]+)?
#include <metal_stdlib>
using namespace metal;
void wait(mem_flags f) { threadgroup_barrier(f, memory_order_acquire); }
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  wait(mem_flags::mem_device | mem_flags::mem_threadgroup);
  o[t] = 1.0;
}
