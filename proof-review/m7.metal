// EXPECT valid: a no-mip embedded sampler passed to a helper; the size read should be that of level 0 (it is that of level 2: known gap)
#include <metal_stdlib>
using namespace metal;
static float4 h(texture2d<float> a, sampler s, int2 off) { return a.sample(s, float2(0.25), level(2), off); }
kernel void k(texture2d<float> a [[texture(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) {
  constexpr sampler s(filter::linear);
  o[0] = h(a, s, q);
}
