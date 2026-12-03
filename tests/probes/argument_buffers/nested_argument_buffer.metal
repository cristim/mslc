// EXPECT: error nested in an argument buffer
#include <metal_stdlib>
using namespace metal;
struct T { texture2d<float> a; };
struct R { T t; sampler s; };
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { o[0] = r.t.a.sample(r.s, float2(0)); }
