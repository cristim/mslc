// EXPECT: error takes a modulo of 2, 4, 8, 16 or 32, and this one is 1
// MSL 6.10.2: the modulo is 2, 4, 8, 16 or 32.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = simd_shuffle_and_fill_down(o[t], o[t], 1, 1);
}
