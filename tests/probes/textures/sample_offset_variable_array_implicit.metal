// EXPECT: valid
// The level and the derivatives come from the unmoved coordinate without its layer.
// DISASM-CAPTURE: OpImageQueryLod %v2float %[0-9A-Za-z_]+ (%[0-9A-Za-z_]+)
// DISASM-MATCH-CAPTURED: $1 = OpVectorShuffle %v2float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ 0 1
// DISASM-MATCH-CAPTURED: OpDPdx %v2float $1
// DISASM-MATCH-CAPTURED: OpDPdy %v2float $1
// DISASM-MATCH: OpImageSampleExplicitLod .* Grad
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(float4 p [[position]], texture2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]],
                    constant int2& q [[buffer(0)]]) {
  return a.sample(s, p.xy / 64.0f, 1u, q);
}
