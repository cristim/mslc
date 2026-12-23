// EXPECT: valid
// MSL 6.10.3: 64-bit sums, products, minima, maxima and bit operations are combined from the shuffled halves of the four lanes, so no group arithmetic sees a 64-bit type.
// DISASM: OpSLessThan %v2bool
// DISASM: OpSGreaterThan %v2bool
// DISASM: OpULessThan %bool
// DISASM-NOT: OpCapability GroupNonUniformClustered
// DISASM-NOT: OpCapability GroupNonUniformArithmetic
// DISASM-NOT: OpGroupNonUniformIAdd
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device long* s [[buffer(1)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_sum(o[t]) + quad_product(o[t]) + quad_min(o[t]) + quad_max(o[t]) + quad_and(o[t]) + quad_or(o[t]) + quad_xor(o[t])
    + quad_prefix_inclusive_sum(o[t]) + quad_prefix_exclusive_product(o[t]);
  long2 v = long2(s[t], -s[t]);
  v = quad_min(v) + quad_max(v);
  s[t] = v.x + v.y;
}
