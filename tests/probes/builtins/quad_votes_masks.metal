// EXPECT: valid
// The vote masks are ulong here, as simd_ballot's is; Apple's quad_vote converts only by an explicit cast.
// DISASM: OpGroupNonUniformBallot
#include <metal_stdlib>
using namespace metal;
kernel void quad_votes_masks(device ulong* out [[buffer(0)]], device const int* in [[buffer(1)]], uint gid [[thread_position_in_grid]])
{
    ulong b = quad_ballot(in[gid] > 0);
    ulong m = quad_active_threads_mask();
    ulong s = simd_active_threads_mask();
    out[gid] = b + m + s + (quad_all(in[gid] > 0) ? 1 : 0) + (quad_any(in[gid] > 0) ? 2 : 0) + (quad_is_first() ? 4 : 0);
}
