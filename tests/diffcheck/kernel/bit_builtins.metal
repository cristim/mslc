// popcount, clz, ctz, reverse_bits, extract_bits, insert_bits and abs of unsigned, on every width, signed and unsigned.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=6 elems=512

#define ALL(T, W) \
    uint off_##T = x[i] % W; uint cnt_##T = y[i] % (W - off_##T + 1); \
    out_##T[i] = popcount(a_##T[i]); \
    out_##T[i + 64] = clz(a_##T[i]); \
    out_##T[i + 128] = ctz(a_##T[i]); \
    out_##T[i + 192] = reverse_bits(a_##T[i]); \
    out_##T[i + 256] = extract_bits(a_##T[i], off_##T, cnt_##T); \
    out_##T[i + 320] = insert_bits(a_##T[i], a_##T[i + 64], off_##T, cnt_##T);

kernel void bit_builtins(
    device const uint* x [[buffer(0)]],
    device const uint* y [[buffer(1)]],
    device const char* a_char [[buffer(2)]],
    device char* out_char [[buffer(3)]],
    device const uchar* a_uchar [[buffer(4)]],
    device uchar* out_uchar [[buffer(5)]],
    device const short* a_short [[buffer(6)]],
    device short* out_short [[buffer(7)]],
    device const ushort* a_ushort [[buffer(8)]],
    device ushort* out_ushort [[buffer(9)]],
    device const int* a_int [[buffer(10)]],
    device int* out_int [[buffer(11)]],
    device const uint* a_uint [[buffer(12)]],
    device uint* out_uint [[buffer(13)]],
    device const long* a_long [[buffer(14)]],
    device long* out_long [[buffer(15)]],
    device const ulong* a_ulong [[buffer(16)]],
    device ulong* out_ulong [[buffer(17)]],
    uint i [[thread_position_in_grid]])
{
    ALL(char, 8u) ALL(uchar, 8u) ALL(short, 16u) ALL(ushort, 16u) ALL(int, 32u) ALL(uint, 32u) ALL(long, 64u) ALL(ulong, 64u)
    out_uint[i + 384] = abs(a_uint[i]);
}
