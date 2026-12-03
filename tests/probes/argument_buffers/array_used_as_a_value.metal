// EXPECT: error not the array as a value
#include <metal_stdlib>
using namespace metal;
struct R { array<texture2d<float>, 4> t; sampler s; };
float4 f(texture2d<float> x, sampler s) { return x.sample(s, float2(0)); }
kernel void k(constant R& r [[buffer(0)]], device float4* o [[buffer(1)]]) { auto a = r.t; o[0] = f(a[0], r.s); }
