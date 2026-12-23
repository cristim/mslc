// A pixel data type used as its ALU value (MSL 2.7), against an Apple GPU: arithmetic, comparison, construction,
// braces, a library function, assignment from a scalar and between two formats of one ALU type.
#include <metal_stdlib>
using namespace metal;
// RUN: grid=64 local=8 seed=17 cases=3 elems=512

struct Held { rgba8unorm<half4> a; };

kernel void pixel_types_operations(
    device const uint* w [[buffer(0)]], device const float4* f [[buffer(1)]],
    device rgba8unorm<half4>* o [[buffer(2)]], device float4* r [[buffer(3)]],
    uint i [[thread_position_in_grid]]) {
    device const rgba8unorm<half4>* p = (device const rgba8unorm<half4>*)w;
    device const rgba8snorm<half4>* s = (device const rgba8snorm<half4>*)w;
    r[i * 4] = float4(p[i] + p[i + 1]);
    r[i * 4 + 1] = float4(-p[i] * 0.5h);
    r[i * 4 + 2] = float4(p[i] < half4(f[i])) + float4(half4(f[i]) != p[i]);
    r[i * 4 + 3] = float4(p[i] == p[i + 1], p[i] != p[i], max(p[i], p[i + 1]).y, 1.0);
    Held held = {half4(f[i])};
    o[i * 4] = held.a;
    o[i * 4 + 1] = rgba8unorm<half4>(half(f[i].x));
    o[i * 4 + 2] = s[i];
    rgba8unorm<half4> none = {};
    o[i * 4 + 3] = none;
}
