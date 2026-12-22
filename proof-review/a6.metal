// EXPECT: valid; one helper, two different arrays, nested, beside scalar parameters, plus one dynamic element
#include <metal_stdlib>
using namespace metal;
float4 one(texture2d<float> t, sampler s, float2 uv) { return t.sample(s, uv); }
float4 in(float a, thread const array<texture2d<float>, 3>& t, uint i, array<sampler, 2> s, float2 uv) { return a * one(t[i], s[i & 1], uv); }
float4 out(array<texture2d<float>, 3> t, array<sampler, 2> s, float2 uv, uint i) { return in(2, t, i, s, uv); }
struct In { float4 p [[position]]; float2 uv; uint w [[flat]]; };
fragment float4 f(In i [[stage_in]], array<texture2d<float>, 3> a, array<texture2d<float>, 3> b, array<sampler, 2> s) {
    return out(a, s, i.uv, i.w) + out(b, s, i.uv, 1) + one(a[0], s[1], i.uv);
}
