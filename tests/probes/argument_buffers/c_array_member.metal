// EXPECT: error a C array of textures or samplers
#include <metal_stdlib>
using namespace metal;
struct R { texture2d<float> t[4]; sampler s; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.t[0].sample(r.s, float2(0)); }
