// EXPECT: error does not accept a value of scoped enum metal::component
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.25), int2(component::y, 0));
}
