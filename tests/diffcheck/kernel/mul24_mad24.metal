// mul24 and mad24 on every integer width Apple accepts, signed and unsigned.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=1 cases=6 elems=512

#define ALL(T) \
    out_##T[i] = mul24(a_##T[i], a_##T[i + 64]); \
    out_##T[i + 64] = mad24(a_##T[i], a_##T[i + 64], a_##T[i + 128]); \
    out_##T[i + 128] = mul24(a_##T[i + 64], a_##T[i + 128]); \
    out_##T[i + 192] = mad24(a_##T[i + 64], a_##T[i + 128], a_##T[i]);

kernel void mul24_mad24(
    device const char* a_char [[buffer(0)]],
    device char* out_char [[buffer(1)]],
    device const uchar* a_uchar [[buffer(2)]],
    device uchar* out_uchar [[buffer(3)]],
    device const short* a_short [[buffer(4)]],
    device short* out_short [[buffer(5)]],
    device const ushort* a_ushort [[buffer(6)]],
    device ushort* out_ushort [[buffer(7)]],
    device const int* a_int [[buffer(8)]],
    device int* out_int [[buffer(9)]],
    device const uint* a_uint [[buffer(10)]],
    device uint* out_uint [[buffer(11)]],
    uint i [[thread_position_in_grid]])
{
    ALL(char) ALL(uchar) ALL(short) ALL(ushort) ALL(int) ALL(uint)
}
