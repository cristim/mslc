// EXPECT: error the texel offset 8 is outside -8 to 7
// The literal offset's range applies to a folded one.
#include <metal_stdlib>
using namespace metal;
constant int2 far = int2(4, 0);
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.5), far * 2);
}
