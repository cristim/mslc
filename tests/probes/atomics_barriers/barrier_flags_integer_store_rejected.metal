// EXPECT: error does not convert to it
// An integer is not a mem_flags.
#include <metal_stdlib>
using namespace metal;
kernel void k(device float* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  mem_flags f = 1;
  threadgroup_barrier(f);
  o[t] = 1.0;
}
