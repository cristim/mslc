// The quad-group functions on two quads of four threads: shuffles, rotates, fills, reductions, scans, votes.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=8 local=8 seed=1 cases=6 elems=256

kernel void quad_ops(
    device const int* a [[buffer(0)]], device int* o [[buffer(1)]],
    device const float* f [[buffer(2)]], device float* of [[buffer(3)]],
    device const short* s [[buffer(4)]], device short* os [[buffer(5)]],
    device const uint2* v [[buffer(6)]], device uint2* ov [[buffer(7)]],
    uint i [[thread_position_in_grid]])
{
    int x = a[i], y = a[i + 4];
    ushort d = ushort(a[i + 8] & 3) , m = (a[i + 12] & 1) ? 2 : 4;
    ushort dl = ushort(a[12] & 3);   // the same in every thread, as the shifts require
    o[i * 32 + 0] = quad_shuffle(x, ushort(a[i + 16] & 3));
    o[i * 32 + 1] = quad_shuffle_up(x, dl);
    o[i * 32 + 2] = quad_shuffle_down(x, dl);
    o[i * 32 + 3] = quad_shuffle_rotate_up(x, dl);
    o[i * 32 + 4] = quad_shuffle_rotate_down(x, dl);
    o[i * 32 + 5] = quad_shuffle_and_fill_up(x, y, dl);
    o[i * 32 + 6] = quad_shuffle_and_fill_down(x, y, dl);
    o[i * 32 + 7] = quad_shuffle_and_fill_up(x, y, 1, 2);
    o[i * 32 + 8] = quad_shuffle_and_fill_down(x, y, 1, 2);
    o[i * 32 + 9] = quad_shuffle_and_fill_up(x, y, dl, 4);
    o[i * 32 + 10] = quad_shuffle_and_fill_down(x, y, dl, 4);
    o[i * 32 + 11] = quad_broadcast_first(x);
    o[i * 32 + 12] = quad_broadcast(x, ushort(a[12] & 3));
    o[i * 32 + 13] = quad_shuffle_xor(x, ushort(a[13] & 3));
    o[i * 32 + 14] = quad_sum(x);
    o[i * 32 + 15] = quad_product(x);
    o[i * 32 + 16] = quad_min(x);
    o[i * 32 + 17] = quad_max(x);
    o[i * 32 + 18] = quad_and(x);
    o[i * 32 + 19] = quad_or(x);
    o[i * 32 + 20] = quad_xor(x);
    o[i * 32 + 21] = quad_prefix_inclusive_sum(x);
    o[i * 32 + 22] = quad_prefix_exclusive_sum(x);
    o[i * 32 + 23] = quad_prefix_inclusive_product(x);
    o[i * 32 + 24] = quad_prefix_exclusive_product(x);
    o[i * 32 + 25] = quad_all(x > 0) ? 1 : 0;
    o[i * 32 + 26] = quad_any(x > 0) ? 1 : 0;
    o[i * 32 + 27] = quad_is_first() ? 1 : 0;
    o[i * 32 + 28] = ushort(quad_ballot(x > 0)) & 15;
    o[i * 32 + 29] = ushort(quad_active_threads_mask()) & 15;
    // Divergent: only some lanes of the quad are active, and the scans and reductions skip the others.
    int dv = 0, dw = 0;
    if (a[i + 40] & 1) {
        dv = quad_prefix_inclusive_sum(x);
        dw = quad_prefix_exclusive_product(x) + quad_sum(x) + quad_max(x) + (quad_is_first() ? 1000 : 0)
            + int(ushort(quad_active_threads_mask()) & 15) + quad_broadcast_first(x);
    } else if (a[i + 44] & 1) {
        dv = quad_prefix_exclusive_sum(x);
        dw = quad_prefix_inclusive_product(x) + quad_min(x) + (quad_all(x > 0) ? 1 : 0);
    }
    o[i * 32 + 30] = dv;
    o[i * 32 + 31] = dw;

    float p = float(a[i + 20] & 31), q = f[i + 4];
    of[i * 16] = quad_shuffle_up(p, 1);
    of[i * 16 + 1] = quad_shuffle_and_fill_down(p, q, 2);
    of[i * 16 + 2] = quad_prefix_inclusive_sum(p);
    of[i * 16 + 3] = quad_prefix_inclusive_product(p);
    of[i * 16 + 4] = quad_min(p);
    of[i * 16 + 5] = quad_broadcast_first(p);

    // Signed zeros: -0.0 survives a sum and a scan, including the first lane of an exclusive one.
    float z = (a[i + 48] & 1) ? -0.0f : 0.0f;
    of[i * 16 + 6] = quad_prefix_inclusive_sum(z);
    of[i * 16 + 7] = quad_prefix_exclusive_sum(z);
    of[i * 16 + 8] = quad_sum(z);
    of[i * 16 + 9] = quad_prefix_inclusive_product(z);
    // Another value than above: Apple gives a float scan repeated in a branch the result of the whole quad.
    float zb = (a[i + 56] & 1) ? -0.0f : 0.0f;
    if (a[i + 52] & 1) {
        of[i * 16 + 10] = quad_prefix_inclusive_sum(zb);
        of[i * 16 + 11] = quad_prefix_exclusive_sum(zb);
    }

    short t = s[i];
    os[i * 8] = quad_shuffle_down(t, 1);
    os[i * 8 + 1] = quad_sum(t);
    os[i * 8 + 2] = quad_prefix_inclusive_sum(t);

    uint2 w = v[i];
    ov[i * 8] = quad_shuffle_rotate_down(w, 1);
    ov[i * 8 + 1] = quad_prefix_exclusive_sum(w);
    ov[i * 8 + 2] = quad_xor(w);
}
