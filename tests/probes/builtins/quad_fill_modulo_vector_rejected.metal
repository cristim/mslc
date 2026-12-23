// EXPECT: error a scalar cannot be converted to a vector
// A vector is no modulo.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_shuffle_and_fill_up(o[t], o[t], 1, ushort2(2, 2));
}
