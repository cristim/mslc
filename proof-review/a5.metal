// EXPECT error the texel offset 8 is outside -8 to 7
#include <metal_stdlib>
using namespace metal;
kernel void k(texture3d<float> v [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(0)]]) {
  o[0] = v.sample(s, float3(0.5f), level(0), int3(0, 0, 8));
}
