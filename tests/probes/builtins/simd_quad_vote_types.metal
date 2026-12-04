// EXPECT: valid
// simd_vote and quad_vote as locals, helper parameters and returns, with vote_t, the explicit constructors
// (default 0) and the explicit conversions. quad_ballot is a 16-bit value, simd_ballot a 64-bit one.
// DISASM: OpCapability Int16
// DISASM: OpCapability Int64
// DISASM-MATCH: OpGroupNonUniformBallot %v4uint %uint_3[0-9_]*
// DISASM-MATCH: OpUConvert %ushort
// DISASM-MATCH: OpBitwiseAnd %ushort %[0-9a-z_]+ %ushort_15
#include <metal_stdlib>
using namespace metal;
static bool helperAll(simd_vote v) { return v.all(); }
static quad_vote helperMake(ushort m) { return quad_vote(m); }
kernel void k(device ulong* out [[buffer(0)]], uint tid [[thread_position_in_grid]])
{
    simd_vote sv = simd_ballot(tid < 2);
    quad_vote qv = quad_ballot(tid < 2);
    simd_vote::vote_t a = ulong(sv);
    quad_vote::vote_t b = ushort(qv);
    simd_vote s2 = simd_vote(a);
    quad_vote q2 = helperMake(b);
    simd_vote s3 = simd_vote();
    out[tid] = ulong(sv) + ulong(ushort(qv)) + (helperAll(s2) ? 1 : 0) + (qv.any() ? 2 : 0) + (q2.all() ? 4 : 0)
        + ulong(s3) + ulong(simd_active_threads_mask()) + ushort(quad_active_threads_mask());
}
