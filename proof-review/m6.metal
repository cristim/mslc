// EXPECT error: -9 is out of range on an array (a mutated lower bound must be caught)
#include <metal_stdlib>
using namespace metal;
constant int2 lo = int2(-9, 0);
fragment float4 f(texture2d_array<float> b [[texture(1)]], sampler s [[sampler(0)]]) { return b.sample(s, float2(0.25), 0u, lo); }
