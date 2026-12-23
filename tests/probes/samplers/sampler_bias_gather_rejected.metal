// EXPECT: error gather through a sampler with a bias is not lowered
// MSL 2.10, 6.13: the level a gather reads through such a sampler is not stated.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) { constexpr sampler s(bias(1.0f)); return t.gather(s, p.xy); }
