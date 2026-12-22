// EXPECT: valid
// The source lane is added to this thread's quad base, SubgroupLocalInvocationId & ~3. No value test can show
// it where the device's subgroups have four lanes, since the base is 0 there.
// DISASM-CAPTURE: (%[0-9]+) = OpLoad %uint %SubgroupLocalInvocationId
// DISASM-CAPTURE: (%[0-9]+) = OpBitwiseAnd %uint %[0-9]+ %uint_4294967292
// DISASM-CAPTURE: (%[0-9]+) = OpIAdd %uint %[0-9]+ %[0-9]+
// DISASM-MATCH-CAPTURED: $2 = OpBitwiseAnd %uint $1 %uint_4294967292
// DISASM-MATCH-CAPTURED: $3 = OpIAdd %uint $2 %
// DISASM-MATCH-CAPTURED: OpGroupNonUniformShuffle %uint %uint_3(_[0-9]+)? %[0-9]+ $3
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* o [[buffer(0)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_shuffle(o[t], ushort(t));
}
