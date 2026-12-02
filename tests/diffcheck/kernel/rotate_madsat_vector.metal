// rotate and madsat on every width, signed and unsigned.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=3 cases=6 elems=512

#define ALL(T) \
    out_##T[i] = rotate(a_##T[i], a_##T[i + 64]); \
    out_##T[i + 64] = rotate(a_##T[i], a_##T[i + 128]); \
    out_##T[i + 128] = madsat(a_##T[i], a_##T[i + 64], a_##T[i + 128]); \
    out_##T[i + 192] = madsat(a_##T[i + 64], a_##T[i + 128], a_##T[i]);

kernel void rotate_madsat_vector(
    device const char4* a_char [[buffer(0)]],
    device char4* out_char [[buffer(1)]],
    device const uchar3* a_uchar [[buffer(2)]],
    device uchar3* out_uchar [[buffer(3)]],
    device const short2* a_short [[buffer(4)]],
    device short2* out_short [[buffer(5)]],
    device const ushort4* a_ushort [[buffer(6)]],
    device ushort4* out_ushort [[buffer(7)]],
    device const int2* a_int [[buffer(8)]],
    device int2* out_int [[buffer(9)]],
    device const uint4* a_uint [[buffer(10)]],
    device uint4* out_uint [[buffer(11)]],
    device const long2* a_long [[buffer(12)]],
    device long2* out_long [[buffer(13)]],
    device const ulong3* a_ulong [[buffer(14)]],
    device ulong3* out_ulong [[buffer(15)]],
    uint i [[thread_position_in_grid]])
{
    ALL(char) ALL(uchar) ALL(short) ALL(ushort) ALL(int) ALL(uint) ALL(long) ALL(ulong)
}
