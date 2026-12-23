// EXPECT: error takes a modulo of 2 or 4, and this one is 8
// MSL 6.10.3: a constant folds, and 8 is wider than a quad.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  constexpr ushort m = 8;
  o[t] = quad_shuffle_and_fill_down(o[t], o[t], 1, m);
}
