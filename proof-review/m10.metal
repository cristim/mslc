// EXPECT error as on master: a component is not an int, so it is no offset component
#include <metal_stdlib>
using namespace metal;
fragment float4 f(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) { return a.sample(s, float2(0.25), int2(component::y, 0)); }
