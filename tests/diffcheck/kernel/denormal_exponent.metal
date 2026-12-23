// frexp and ilogb of float denormals read from a buffer: the Apple GPU gives their true exponent and mantissa,
// although its arithmetic and comparisons flush them.
// Copyright (C) 2026 Lubos Dolezel
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=3 cases=3 elems=256

kernel void denormal_exponent(
    device const uint* in [[buffer(0)]],
    device uint* out [[buffer(1)]],
    uint i [[thread_position_in_grid]])
{
    // Every position of the highest set bit, both signs; the last lane of each 24 is a zero.
    uint low = (in[i] & 0x007fffffu) >> (i % 24u);
    float x = as_type<float>(low | (in[i] & 0x80000000u));
    float3 v = float3(x, as_type<float>((in[i + 64] & 0x807fffffu)), as_type<float>(in[i + 128]));
    device uint* o = out + i * 12;
    int e;
    float m = frexp(x, e);
    o[0] = as_type<uint>(m);
    o[1] = uint(e);
    o[2] = uint(ilogb(x));
    int3 e3;
    float3 m3 = frexp(v, e3);
    int3 l3 = ilogb(v);
    for (int j = 0; j < 3; ++j) {
        o[3 + j] = isnan(m3[j]) ? 0x7fc00000u : as_type<uint>(m3[j]);
        o[6 + j] = uint(e3[j]);
        o[9 + j] = uint(l3[j]);
    }
}
