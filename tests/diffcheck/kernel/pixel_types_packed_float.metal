// Loads and stores of rg11b10f and rgb9e5 (MSL 2.7, 8.7.4 and 8.7.5), against an Apple GPU. Loads read any
// word. Stores write values from 0 to 1023.98 in steps of 1/64, which need rounding and include ties.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=13 cases=3 elems=512

kernel void pixel_types_packed_float(
    device const uint* w [[buffer(0)]],
    device rg11b10f<float3>* a [[buffer(1)]], device rgb9e5<float3>* b [[buffer(2)]],
    device float4* ra [[buffer(3)]], device float4* rb [[buffer(4)]],
    uint i [[thread_position_in_grid]]) {
    float3 x = ((device const rg11b10f<float3>*)w)[i];
    float3 y = ((device const rgb9e5<float3>*)w)[i];
    ra[i] = float4(x, 1.0);
    rb[i] = float4(y, 1.0);
    float3 v = float3(float(w[i] & 0xffffu), float((w[i] >> 16) & 0xffffu), float((w[i] >> 8) & 0xffffu)) / 64.0;
    a[i] = v;
    b[i] = v;
}
