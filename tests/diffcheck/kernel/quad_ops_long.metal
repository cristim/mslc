// NEEDS-METAL: 4.1
// The quad-group functions on long and ulong (MSL 6.10.3), whose two halves differ in every value.
// The specification lists the two types; Apple's Metal 4.0 compiler has no such overloads.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=8 local=8 seed=1 cases=6 elems=256

kernel void quad_ops_long(
    device const uint* a [[buffer(0)]], device ulong* o [[buffer(1)]],
    device long* os [[buffer(2)]], device ulong3* ov [[buffer(3)]],
    uint i [[thread_position_in_grid]])
{
    ulong x = (ulong(a[i]) << 32) | ulong(a[i + 4]);
    ulong y = (ulong(a[i + 8]) << 32) | ulong(a[i + 12]);
    long sx = long(x), sy = long(y);
    ushort dl = ushort(a[16] & 3);   // the same in every thread, as the shifts require
    o[i * 32 + 0] = quad_shuffle(x, ushort(a[i + 20] & 3));
    o[i * 32 + 1] = quad_shuffle_up(x, dl);
    o[i * 32 + 2] = quad_shuffle_down(x, dl);
    o[i * 32 + 3] = quad_shuffle_rotate_up(x, dl);
    o[i * 32 + 4] = quad_shuffle_rotate_down(x, dl);
    o[i * 32 + 5] = quad_shuffle_and_fill_up(x, y, dl);
    o[i * 32 + 6] = quad_shuffle_and_fill_down(x, y, dl);
    o[i * 32 + 7] = quad_shuffle_and_fill_up(x, y, 1, 2);
    o[i * 32 + 8] = quad_shuffle_and_fill_down(x, y, 1, 2);
    o[i * 32 + 9] = quad_broadcast_first(x);
    o[i * 32 + 10] = quad_broadcast(x, 2);
    o[i * 32 + 11] = quad_shuffle_xor(x, 1);
    o[i * 32 + 12] = quad_sum(x);
    o[i * 32 + 13] = quad_product(x);
    o[i * 32 + 14] = quad_min(x);
    o[i * 32 + 15] = quad_max(x);
    o[i * 32 + 16] = quad_and(x);
    o[i * 32 + 17] = quad_or(x);
    o[i * 32 + 18] = quad_xor(x);
    o[i * 32 + 19] = quad_prefix_inclusive_sum(x);
    o[i * 32 + 20] = quad_prefix_exclusive_sum(x);
    o[i * 32 + 21] = quad_prefix_inclusive_product(x);
    o[i * 32 + 22] = quad_prefix_exclusive_product(x);
    os[i * 8] = quad_min(sx);
    os[i * 8 + 1] = quad_max(sx);
    os[i * 8 + 2] = quad_sum(sx);
    os[i * 8 + 3] = quad_shuffle_rotate_down(sy, 1);
    // All negative and all positive, so that the starting value of a maximum or a minimum shows.
    long negative = long(x | 0x8000000000000000ul), positive = long(x & 0x7ffffffffffffffful);
    os[i * 8 + 4] = quad_max(negative);
    os[i * 8 + 5] = quad_min(positive);
    // Divergent: only some lanes of the quad are active, and the scans and reductions skip the others.
    ulong dv = 0, dw = 0;
    long dmin = 0, dmax = 0;
    if (a[i + 24] & 1) {
        dv = quad_prefix_inclusive_sum(x) + quad_min(x);
        dw = quad_prefix_exclusive_product(x) + quad_max(x) + quad_broadcast_first(x);
        dmin = quad_min(positive);
        dmax = quad_max(negative);
    } else if (a[i + 28] & 1) {
        dv = quad_sum(x) + quad_and(x);
        dw = quad_or(x) + quad_xor(y);
        dmin = quad_min(sx);
        dmax = quad_max(sx);
    }
    o[i * 32 + 23] = dv;
    o[i * 32 + 24] = dw;
    os[i * 8 + 6] = dmin;
    os[i * 8 + 7] = dmax;
    ulong3 v = ulong3(x, y, x ^ y);
    ov[i * 4] = quad_shuffle_rotate_up(v, 1);
    ov[i * 4 + 1] = quad_sum(v);
    ov[i * 4 + 2] = quad_max(v);
}
