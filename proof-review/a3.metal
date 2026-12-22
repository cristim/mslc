// EXPECT valid: 3D implicit, bias and min_lod_clamp: OpDPdx/OpDPdy/OpVectorTimesScalar v3float, OpImageQueryLod with the unmoved v3float, Grad|MinLod
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture3d<float> v [[texture(0)]], sampler s [[sampler(0)]], constant int3& q [[buffer(0)]]) {
  return v.sample(s, p.xyz / 64.0f, q) + v.sample(s, p.xyz / 64.0f, bias(2), q) + v.sample(s, p.xyz / 64.0f, bias(2), min_lod_clamp(1), q);
}
