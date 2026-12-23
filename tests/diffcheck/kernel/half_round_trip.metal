// A float narrowed to half and widened again is rounded to a half: to nearest, ties to even, over the normal
// range. h keeps the stored bits of the same values.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=31 cases=3 elems=256

kernel void half_round_trip(
    device const uint* w [[buffer(0)]], device half4* h [[buffer(1)]], device float4* r [[buffer(2)]],
    device float* s [[buffer(3)]], uint i [[thread_position_in_grid]]) {
    // Between 0.5 and 2, so no value is a half already.
    float4 v = as_type<float4>((uint4(w[i], w[i + 64], w[i + 128], w[i + 192]) & 0x00ffffffu) + 0x3f000000u);
    h[i] = half4(v);
    r[i] = float4(half4(v));
    s[i] = float(half(v.x));
}
