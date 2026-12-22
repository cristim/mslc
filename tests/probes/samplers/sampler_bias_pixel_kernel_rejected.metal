// EXPECT: error a sample with level, gradients or coord::pixel through a sampler with a bias is not lowered
// MSL 2.10: a coord::pixel sampler reads one level, and whether the bias moves it is not stated.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(coord::pixel, bias(1.0f)); o[0] = t.sample(s, float2(1.5)); }
