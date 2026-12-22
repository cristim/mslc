// EXPECT: valid
// The level comes from the coordinate without the layer, and so do the derivatives.
// DISASM-MATCH: OpImageQueryLod %v2float
// DISASM-MATCH: OpDPdx %v2float
// DISASM-MATCH: OpDPdy %v2float
// DISASM-MATCH: OpImageSampleExplicitLod .* Grad
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(float4 p [[position]], texture2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]],
                    constant int2& q [[buffer(0)]]) {
  return a.sample(s, p.xy / 64.0f, 1u, q);
}
