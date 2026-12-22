// EXPECT: error the offset of sample has to be a constant int2 from -8 to 7
#include <metal_stdlib>
using namespace metal;
constant int2 low = int2(-9, 0);
fragment float4 hit(texture2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.5), 0u, low);
}
