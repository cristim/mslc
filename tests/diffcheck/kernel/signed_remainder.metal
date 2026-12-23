// % with negative operands: the remainder takes the dividend's sign, on every integer width and on vectors.
// Vulkan leaves OpSRem undefined there, so mslc does not use it.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=2 cases=3 elems=256

kernel void signed_remainder(
    device const int* in [[buffer(0)]],
    device int* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    int a = in[i];
    // Divisors of both signs that are neither 0 nor -1.
    int b = (in[i + 64] % 1000) + ((i & 1u) != 0u ? 1001 : -1001);
    device int* o = out + i * 16;
    o[0] = a % b;
    o[1] = a % 3;
    o[2] = a % -7;
    o[3] = (a % 100) % b;
    int3 v = int3(a, -(a / 2), a / 3) % int3(b, 5, -11);
    o[4] = v.x;
    o[5] = v.y;
    o[6] = v.z;
    int2 w = int2(a, b) % 9;
    o[7] = w.x;
    o[8] = w.y;
    o[9] = short(a) % short(13);
    o[10] = char(a) % char(-5);
    long l = long(a) * 100003L;
    o[11] = int(l % long(b));
    int c = a;
    c %= b;
    o[12] = c;
}
