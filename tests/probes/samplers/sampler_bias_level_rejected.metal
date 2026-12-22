// EXPECT: error a sample with level, gradients or coord::pixel through a sampler with a bias is not lowered
// MSL 2.10: whether the bias is added to a level given at the call is not stated.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return t.sample(s, p.xy, level(1.5f)); }
