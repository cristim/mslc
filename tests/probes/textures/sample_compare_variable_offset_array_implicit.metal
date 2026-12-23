// EXPECT: valid
// DISASM-MATCH: OpDPdx %v2float
// DISASM-MATCH: OpImageSampleDrefExplicitLod .* Grad
// DISASM-NOT: OpImageSampleDrefImplicitLod
#include <metal_stdlib>
using namespace metal;
fragment float4 f(float4 p [[position]], depth2d_array<float> d [[texture(0)]], sampler s [[sampler(0)]],
                  constant int2& q [[buffer(0)]]) {
  return float4(d.sample_compare(s, p.xy / 64.0f, 1u, 0.5f, q));
}
