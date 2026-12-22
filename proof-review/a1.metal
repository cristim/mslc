// EXPECT valid: OpImageQueryLod takes the v2float shuffle, not the v3float; Dref ExplicitLod Grad|MinLod with v2 gradients scaled by Exp2; Dref coordinate is v3 with the unmoved layer
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], depth2d_array<float> d [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], constant uint& l [[buffer(1)]]) {
  return float4(d.sample_compare(s, p.xy / 64.0f, l, 0.5f, bias(1.5f), min_lod_clamp(1.0f), q), d.sample_compare(s, p.xy / 64.0f, l, 0.5f, q), d.sample(s, p.xy / 64.0f, l, q), 1.0f);
}
