// EXPECT: error a cast between mem_flags and another type is not lowered
// mem_flags has no integer values in the specification.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  threadgroup_barrier(mem_flags(1));
  o[t] = 1.0;
}
