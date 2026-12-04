// EXPECT: valid
// quad_ballot and quad_active_threads_mask return quad_vote, simd_active_threads_mask a simd_vote; each converts to
// its vote_t only by an explicit cast.
// DISASM: OpGroupNonUniformBallot
#include <metal_stdlib>
using namespace metal;
kernel void quad_votes_masks(device ulong* out [[buffer(0)]], device const int* in [[buffer(1)]], uint gid [[thread_position_in_grid]])
{
    ulong b = ushort(quad_ballot(in[gid] > 0));
    ulong m = ushort(quad_active_threads_mask());
    ulong s = ulong(simd_active_threads_mask());
    out[gid] = b + m + s + (quad_all(in[gid] > 0) ? 1 : 0) + (quad_any(in[gid] > 0) ? 2 : 0) + (quad_is_first() ? 4 : 0);
}
