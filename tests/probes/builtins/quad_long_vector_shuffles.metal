// EXPECT: valid
// MSL 6.10.3: a long3 travels as two uint3 halves.
// DISASM-MATCH: OpGroupNonUniformShuffle %v3uint 
// DISASM-NO-MATCH: OpGroupNonUniformShuffle %v3u?long 
#include <metal_stdlib>
using namespace metal;
kernel void k(device long3* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  long3 x = o[t], y = x + 1;
  o[t] = quad_shuffle(x, ushort(t)) + quad_shuffle_up(x, 1) + quad_shuffle_down(x, 1) + quad_shuffle_rotate_up(x, 1)
    + quad_shuffle_rotate_down(x, 1) + quad_shuffle_and_fill_up(x, y, 1) + quad_shuffle_and_fill_down(x, y, 1, 2);
}
