// pack_*_to_unorm10a2 and unorm565, and their unpack functions, on float and half, against an Apple GPU.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=7 cases=3 elems=512

kernel void unorm_fields(
    device const float4* f4 [[buffer(0)]], device uint* pf10 [[buffer(1)]],
    device const half4* h4 [[buffer(2)]], device uint* ph10 [[buffer(3)]],
    device const float3* f3 [[buffer(4)]], device ushort* pf565 [[buffer(5)]],
    device const half3* h3 [[buffer(6)]], device ushort* ph565 [[buffer(7)]],
    device const uint* w [[buffer(8)]],
    device float4* uf10 [[buffer(9)]], device half4* uh10 [[buffer(10)]],
    device float3* uf565 [[buffer(11)]], device half3* uh565 [[buffer(12)]],
    uint i [[thread_position_in_grid]]) {
    pf10[i] = pack_float_to_unorm10a2(f4[i]);
    ph10[i] = pack_half_to_unorm10a2(h4[i]);
    pf565[i] = pack_float_to_unorm565(f3[i]);
    ph565[i] = pack_half_to_unorm565(h3[i]);
    uf10[i] = unpack_unorm10a2_to_float(w[i]);
    uh10[i] = unpack_unorm10a2_to_half(w[i]);
    uf565[i] = unpack_unorm565_to_float((ushort)w[i]);
    uh565[i] = unpack_unorm565_to_half((ushort)w[i]);
}
