// EXPECT: valid
// MSL 2.10: samplers that differ only in bias are one sampler for the host, and each sample adds its own sampler's bias.
// DISASM-MATCH: OpImageSampleImplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Bias %float_1[^_0-9]
// DISASM-MATCH: OpImageSampleImplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Bias %float_2[^_0-9]
// The last sample has no Bias before the sum:
// DISASM-MATCH: OpImageSampleImplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+[^B]+OpFAdd
// REFLECT: "embedded_sampler": 0
// REFLECT-NOT: "embedded_sampler": 1
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) {
  constexpr sampler a(bias(1.0f));
  constexpr sampler b(bias(2.0f));
  constexpr sampler c;
  return t.sample(a, p.xy) + t.sample(b, p.xy) + t.sample(c, p.xy);
}
