// EXPECT: error is an array of textures or samplers
// It used to be read as one sampler.
#include <metal_stdlib>
using namespace metal;
fragment float4 k(texture2d<float> t [[texture(0)]], sampler s[] [[sampler(0)]]) { return t.sample(s, float2(0)); }
