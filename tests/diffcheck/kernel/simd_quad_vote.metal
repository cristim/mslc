// simd_vote and quad_vote: all() and any() with full and with divergent activity, the explicit constructors and
// conversions. all() is true only when every lane voted true, so a half-active group gives false. The grid is one
// 32-wide simdgroup on Apple and eight 4-lane subgroups on lavapipe, so the 64-bit masks are compared on the
// four lanes of this thread's quad.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=32 seed=1 cases=2 elems=256

static bool simdAll(simd_vote v) { return v.all(); }
static quad_vote quadOf(ushort m) { return quad_vote(m); }

kernel void simd_quad_vote(device const int* a [[buffer(0)]], device int* o [[buffer(1)]],
    uint i [[thread_position_in_grid]], uint lane [[thread_index_in_simdgroup]])
{
    const ulong shift = lane & ~3u;   // this thread's quad within the simdgroup, whatever its width
    simd_vote sv = simd_ballot(true);
    quad_vote qv = quad_ballot(true);
    o[i * 16 + 0] = sv.all() ? 1 : 0;
    o[i * 16 + 1] = qv.all() ? 1 : 0;
    o[i * 16 + 2] = (sv.any() ? 1 : 0) + (qv.any() ? 2 : 0);
    o[i * 16 + 3] = simdAll(simd_active_threads_mask()) ? 1 : 0;
    o[i * 16 + 4] = quad_active_threads_mask().all() ? 1 : 0;
    simd_vote::vote_t wide = ulong(sv);
    quad_vote::vote_t narrow = ushort(qv);
    o[i * 16 + 5] = int((wide >> shift) & 0xF) + int(narrow & 0xF) * 16;
    // The vote follows the data, but lane 0 of a quad always votes true and lane 3 never does, so any() is
    // true and all() false in a group of any width.
    const bool vote = (i & 3) == 0 || ((i & 3) != 3 && (a[i] & 1) != 0);
    simd_vote dv = simd_ballot(vote);
    quad_vote dq = quad_ballot(vote);
    o[i * 16 + 6] = (dv.all() ? 1 : 0) + (dq.all() ? 2 : 0) + (dv.any() ? 4 : 0) + (dq.any() ? 8 : 0);
    o[i * 16 + 7] = int((ulong(dv) >> shift) & 0xF) + int(ushort(dq) & 0xF) * 16;
    // Divergent: the last lane of every quad is inactive, so no group is full. The data-dependent test keeps the
    // compiler from flattening the branch, which makes Apple read every lane as active.
    int d = 0, e = 0, f = 0;
    if ((i & 3) != 3 && a[i + 64] != 0x13572468) {
        d = (simd_ballot(true).all() ? 1 : 0) + (quad_ballot(true).all() ? 2 : 0)
            + (simd_ballot(true).any() ? 4 : 0) + (quad_ballot(true).any() ? 8 : 0);
        e = int((ulong(simd_active_threads_mask()) >> shift) & 0xF) + int(ushort(quad_active_threads_mask())) * 16;
        f = int((ulong(simd_ballot((i & 1) == 0)) >> shift) & 0xF) + int(ushort(quad_ballot((i & 1) == 0))) * 16;
    }
    o[i * 16 + 8] = d;
    o[i * 16 + 9] = e;
    o[i * 16 + 10] = f;
    // Construction: an explicit vote_t, the default 0, and a value an integer expression gave.
    o[i * 16 + 11] = (simd_vote(5).any() ? 1 : 0) + (simd_vote().any() ? 2 : 0) + (quad_vote().any() ? 4 : 0);
    o[i * 16 + 12] = (quad_vote(0xF).all() ? 1 : 0) + (quad_vote(0xE).all() ? 2 : 0) + (quadOf(0xF).any() ? 4 : 0);
    o[i * 16 + 13] = int(ulong(simd_vote(0x1234))) + int(ushort(quad_vote(0x56)));
    o[i * 16 + 14] = int(ulong(simd_vote(ulong(a[i]) & 0xFFFF)) & 0xFF);
    o[i * 16 + 15] = int(ushort(quad_vote(ushort(a[i] & 0xF))));
}
