// EXPECT: error takes a thread_scope enumerator as its scope
// A scope held at run time is refused.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, memory_order_acquire, t);
  o[t] = 1.0;
}
