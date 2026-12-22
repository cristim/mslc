// EXPECT: error a sampler bias with coord::pixel is not lowered
// MSL 2.10: pixel coordinates have one level.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(texture2d<float> t [[texture(0)]]) { constexpr sampler s(coord::pixel, bias(1.0f)); return t.sample(s, float2(0.5)); }
