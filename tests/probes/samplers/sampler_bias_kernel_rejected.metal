// EXPECT: error a sample through a sampler with a bias is lowered in a fragment function only
// MSL 2.10: a kernel has no derivatives, and whether the bias is added to level 0 is not stated.
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) { constexpr sampler s(bias(1.0f)); o[0] = t.sample(s, float2(0.5)); }
