// EXPECT: valid
// MSL 2.10: a sampler's bias is the Bias operand of a sample that takes its level from derivatives, added to the call's
// bias; the host's sampler carries none, so the reflection is that of the sampler without it.
// DISASM-MATCH: OpImageSampleImplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Bias %float_1_5
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFAdd %float %float_0_25 %float_2_5
// DISASM-MATCH-CAPTURED: OpImageSampleImplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Bias $1
// DISASM-MATCH: OpImageSampleDrefImplicitLod %float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Bias %float_n0_75
// REFLECT: "lod_min": 0, "lod_max": 65504
// REFLECT-NOT: bias
#include <metal_stdlib>
using namespace metal;
constexpr sampler F(filter::nearest, bias(2.5f));
float4 look(texture2d<float> t) { constexpr sampler L(filter::linear, bias(1.5f), bias(9)); sampler u = L; return t.sample(u, float2(0.5)); }
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]], depth2d<float> d [[texture(1)]]) {
  constexpr sampler c(compare_func::less, bias(-0.75));
  return look(t) + t.sample(F, p.xy, bias(0.25f)) + d.sample_compare(c, p.xy, 0.5);
}
