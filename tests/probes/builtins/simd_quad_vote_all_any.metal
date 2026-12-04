// EXPECT: valid
// any() is v != 0. quad_vote all() is v == 0xF. simd_vote all() compares with the mask of every lane of the
// simdgroup, ~0 >> (64 - SubgroupSize), so a partly active simdgroup is false. Values: diffcheck/kernel/simd_quad_vote.metal.
// DISASM: OpCapability GroupNonUniformBallot
// DISASM: BuiltIn SubgroupSize
// DISASM-MATCH: OpINotEqual %bool %[0-9a-z_]+ %ulong_0
// DISASM-MATCH: OpINotEqual %bool %[0-9a-z_]+ %ushort_0
// DISASM-MATCH: OpIEqual %bool %[0-9a-z_]+ %ushort_15
// DISASM-MATCH: OpShiftRightLogical %ulong %ulong_18446744073709551615 %[0-9a-z_]+
// DISASM-NO-MATCH: OpGroupNonUniformAll
#include <metal_stdlib>
using namespace metal;
kernel void k(device uint* out [[buffer(0)]], uint tid [[thread_position_in_grid]])
{
    out[tid] = (simd_ballot(tid < 2).all() ? 1u : 0u) | (quad_ballot(tid < 2).any() ? 2u : 0u)
        | (quad_ballot(true).all() ? 4u : 0u) | (simd_active_threads_mask().any() ? 8u : 0u);
}
