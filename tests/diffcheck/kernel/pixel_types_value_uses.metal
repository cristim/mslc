// A pixel data type in a swizzle store, an element list and a matrix column, and constructed through a
// typedef or a template parameter (MSL 2.7, chapter 8), against an Apple GPU.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=23 cases=3 elems=512

typedef rgba8unorm<half4> Colour;
template <typename T> T made(half4 v) { return T(v); }

kernel void pixel_types_value_uses(
    device const uint* w [[buffer(0)]], device const float4* f [[buffer(1)]],
    device Colour* o [[buffer(2)]], device float4* r [[buffer(3)]],
    uint i [[thread_position_in_grid]]) {
    device const Colour* p = (device const Colour*)w;
    device const r8unorm<half>* q = (device const r8unorm<half>*)w;
    half4 v = half4(0.0h);
    v.wzyx = p[i];
    v.y = q[i];
    half2 pair = {q[i + 1], q[i + 2]};
    half4x4 m = half4x4(p[i], p[i + 1], p[i + 2], p[i + 3]);
    r[i * 8] = float4(v);
    r[i * 8 + 1] = float4(float2(pair), 0.0, 1.0);
    for (uint c = 0; c < 4; ++c) {
        r[i * 8 + 2 + c] = float4(m[c]);
    }
    o[i * 4] = Colour(half4(f[i]));
    o[i * 4 + 1] = made<Colour>(half4(f[i]));
    o[i * 4 + 2] = Colour();
}
