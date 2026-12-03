// EXPECT: error index
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t; sampler s; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]], device float* f [[buffer(2)]]) { o[0] = r.t[f[0]].sample(r.s, float2(0)); }
