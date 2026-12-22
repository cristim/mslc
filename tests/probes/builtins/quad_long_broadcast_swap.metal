// EXPECT: valid
// MSL 6.10.3: ulong operands. A 64-bit operand of a group instruction needs shaderSubgroupExtendedTypes, so each half is shuffled on its own.
// DISASM-MATCH: OpGroupNonUniformShuffle %uint 
// DISASM-NOT: OpGroupNonUniformQuadBroadcast
// DISASM-NOT: OpGroupNonUniformQuadSwap
// DISASM-NO-MATCH: OpGroupNonUniform[A-Za-z]* %[a-z0-9]*(long|ulong) 
#include <metal_stdlib>
using namespace metal;
kernel void k(device ulong* o [[buffer(0)]], device long* s [[buffer(1)]], uint t [[thread_position_in_grid]]) {
  o[t] = quad_broadcast(o[t], 1) + quad_shuffle_xor(o[t], 2) + quad_broadcast_first(o[t]);
}
