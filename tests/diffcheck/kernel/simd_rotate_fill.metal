// simd_shuffle_rotate_*, simd_shuffle_and_fill_* with and without a modulo, each against the formula the
// specification gives in terms of simd_shuffle. A simdgroup is 32 lanes on Apple and whatever the device reports on lavapipe, so the
// kernel writes whether each result equals the formula for the group's own size; both devices write 1.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=32 local=32 seed=1 cases=4 elems=1024

kernel void simd_rotate_fill(
    device const int* a [[buffer(0)]], device int* o [[buffer(1)]],
    uint i [[thread_position_in_grid]],
    uint lane [[thread_index_in_simdgroup]], uint size [[threads_per_simdgroup]])
{
    int x = a[i], y = a[i + 32];
    ushort d = ushort(a[0] & 7);
    // rotate
    uint down = (lane + d) % size;
    uint up = (lane + size - d) % size;
    o[i * 16 + 0] = simd_shuffle_rotate_down(x, d) == simd_shuffle(x, down);
    o[i * 16 + 1] = simd_shuffle_rotate_up(x, d) == simd_shuffle(x, up);
    // fill without a modulo: the group is the whole simdgroup
    int fd = lane + d < size ? simd_shuffle(x, lane + d) : simd_shuffle(y, lane + d - size);
    o[i * 16 + 2] = simd_shuffle_and_fill_down(x, y, d) == fd;
    int fu = lane >= d ? simd_shuffle(x, lane - d) : simd_shuffle(y, lane + size - d);
    o[i * 16 + 3] = simd_shuffle_and_fill_up(x, y, d) == fu;
    // with a modulo of 4 and of 8
    uint b4 = lane & ~3u, l4 = lane & 3u;
    ushort d4 = d & 3;
    int fd4 = l4 + d4 < 4 ? simd_shuffle(x, b4 + l4 + d4) : simd_shuffle(y, b4 + l4 + d4 - 4);
    o[i * 16 + 4] = simd_shuffle_and_fill_down(x, y, d4, 4) == fd4;
    int fu4 = l4 >= d4 ? simd_shuffle(x, b4 + l4 - d4) : simd_shuffle(y, b4 + l4 + 4 - d4);
    o[i * 16 + 5] = simd_shuffle_and_fill_up(x, y, d4, 4) == fu4;
    // a modulo of 8, or of the whole simdgroup where that is narrower (lavapipe's is 4 here, Apple's 32)
    ushort m8 = size >= 8 ? 8 : size;
    ushort d8 = d & (m8 - 1);
    uint b8 = lane & ~uint(m8 - 1), l8 = lane & uint(m8 - 1);
    int fd8 = l8 + d8 < m8 ? simd_shuffle(x, b8 + l8 + d8) : simd_shuffle(y, b8 + l8 + d8 - m8);
    o[i * 16 + 6] = simd_shuffle_and_fill_down(x, y, d8, m8) == fd8;
    int fu8 = l8 >= d8 ? simd_shuffle(x, b8 + l8 - d8) : simd_shuffle(y, b8 + l8 + m8 - d8);
    o[i * 16 + 7] = simd_shuffle_and_fill_up(x, y, d8, m8) == fu8;
    // vector and float data
    float2 v = float2(x, y);
    float2 rv = simd_shuffle_rotate_down(v, d);
    o[i * 16 + 8] = all(rv == float2(simd_shuffle(x, down), simd_shuffle(y, down)));
}
