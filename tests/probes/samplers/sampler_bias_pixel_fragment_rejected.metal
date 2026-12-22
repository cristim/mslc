// EXPECT: error a sample with level, gradients or coord::pixel through a sampler with a bias is not lowered
// MSL 2.10: as in a kernel.
#include <metal_stdlib>
using namespace metal;
fragment float4 f(texture2d<float> t [[texture(0)]]) { constexpr sampler s(coord::pixel, bias(1.0f)); return t.sample(s, float2(1.5)); }
