// EXPECT: error the offset of sample has to be a constant int2 from -8 to 7
// An array texture has no computed offset, so a constant out of range stays refused.
#include <metal_stdlib>
using namespace metal;
constant int2 far = int2(8, 0);
fragment float4 hit(texture2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.5), 0u, far);
}
