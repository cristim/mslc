// EXPECT valid: no parameter is added; no push constant block, no OpFunctionParameter %uint
#include <metal_stdlib>
using namespace metal;
float get(texture2d<float> t, sampler s) { return t.sample(s, float2(0.5), level(0)).x; }
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], device float* o [[buffer(0)]]) { o[0] = get(a, s); }
