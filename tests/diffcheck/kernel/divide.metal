// divide on float, half and their vectors, against an Apple GPU. divide is the fast quotient, which Apple
// leaves undefined for infinities and huge operands, so only the moderate and wide profiles are compared.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=5 cases=2 elems=512

kernel void divide_all(
    device const float* af [[buffer(0)]], device float* df [[buffer(1)]],
    device const float3* a3 [[buffer(2)]], device float3* d3 [[buffer(3)]],
    device const half* ah [[buffer(4)]], device half* dh [[buffer(5)]],
    device const half3* ah3 [[buffer(6)]], device half3* dh3 [[buffer(7)]],
    uint i [[thread_position_in_grid]]) {
    df[i] = divide(af[i], af[i + 64]);
    d3[i] = divide(a3[i], a3[i + 64]);
    dh[i] = divide(ah[i], ah[i + 64]);
    dh3[i] = divide(ah3[i], ah3[i + 64]);
    df[i + 64] = fast::divide(af[i], af[i + 128]);
    df[i + 128] = precise::divide(af[i], af[i + 128]);
}
