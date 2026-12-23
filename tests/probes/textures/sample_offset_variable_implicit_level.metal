// EXPECT: valid
// A computed offset on an implicit sample is divided by the size of the level OpImageQueryLod says is accessed.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpImageQueryLod %v2float
// DISASM-MATCH-CAPTURED: OpCompositeExtract %float $1 0
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return a.sample(s, float2(0.25), q);
}
