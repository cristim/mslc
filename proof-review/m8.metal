// EXPECT valid: a bias that varies inside a quad; the shift must not enter the derivatives of the sample
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; float2 uv; };
fragment float4 f(V in [[stage_in]], texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return a.sample(s, in.uv, bias(float(uint(in.p.x) & 1u)), q) + a.sample(s, in.uv, min_lod_clamp(float(uint(in.p.x) & 1u) * 2), q);
}
