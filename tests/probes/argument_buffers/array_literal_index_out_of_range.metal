// EXPECT: error is outside the texture2d<float> array of 4
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t; sampler s; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.t[4].sample(r.s, float2(0)); }
