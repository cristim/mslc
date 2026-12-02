// popcount, clz, ctz, reverse_bits, extract_bits and insert_bits on vectors of each width.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=2 cases=6 elems=512

#define ALL(T, W) \
    uint off_##T = x[i] % W; uint cnt_##T = y[i] % (W - off_##T + 1); \
    out_##T[i] = popcount(a_##T[i]); \
    out_##T[i + 64] = clz(a_##T[i]); \
    out_##T[i + 128] = ctz(a_##T[i]); \
    out_##T[i + 192] = reverse_bits(a_##T[i]); \
    out_##T[i + 256] = extract_bits(a_##T[i], off_##T, cnt_##T); \
    out_##T[i + 320] = insert_bits(a_##T[i], a_##T[i + 64], off_##T, cnt_##T);

kernel void bit_builtins_vector(
    device const uint* x [[buffer(0)]],
    device const uint* y [[buffer(1)]],
    device const char4* a_char4 [[buffer(2)]],
    device char4* out_char4 [[buffer(3)]],
    device const ushort2* a_ushort2 [[buffer(4)]],
    device ushort2* out_ushort2 [[buffer(5)]],
    device const int2* a_int2 [[buffer(6)]],
    device int2* out_int2 [[buffer(7)]],
    device const uint4* a_uint4 [[buffer(8)]],
    device uint4* out_uint4 [[buffer(9)]],
    device const long2* a_long2 [[buffer(10)]],
    device long2* out_long2 [[buffer(11)]],
    device const ulong2* a_ulong2 [[buffer(12)]],
    device ulong2* out_ulong2 [[buffer(13)]],
    uint i [[thread_position_in_grid]])
{
    ALL(char4, 8u) ALL(ushort2, 16u) ALL(int2, 32u) ALL(uint4, 32u) ALL(long2, 64u) ALL(ulong2, 64u)
}
