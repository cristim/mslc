// EXPECT: error a sample with level, gradients or coord::pixel through a sampler with a bias is not lowered
// MSL 2.10: whether the bias is added to the level that gradients at the call give is not stated.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return t.sample(s, p.xy, gradient2d(p.xy, p.xy)); }
