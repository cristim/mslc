// EXPECT: error takes a modulo of 2 or 4, and this one is 3.0
// MSL 6.10.3: a float constant is checked like any other.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_shuffle_and_fill_up(o[t], o[t], 1, 3.0);
}
