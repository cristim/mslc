// EXPECT: error takes a memory_order enumerator as its order
// An order held at run time is refused: Vulkan takes constant semantics.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags::mem_threadgroup, t);
  o[t] = 1.0;
}
