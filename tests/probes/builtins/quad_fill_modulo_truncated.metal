// EXPECT: valid
// DISASM-NOT: OpConstant %uint 65538
// The modulo is a ushort parameter: 65538 converts to 2.
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_shuffle_and_fill_up(o[t], o[t], 1, 65538);
}
