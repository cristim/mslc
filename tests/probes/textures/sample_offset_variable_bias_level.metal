// EXPECT: valid
// With bias(b) the level is the unclamped lod of OpImageQueryLod plus b, raised to min_lod_clamp.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpImageQueryLod %v2float
// DISASM-MATCH-CAPTURED: OpCompositeExtract %float $1 1
// DISASM-MATCH: OpExtInst %float %[0-9A-Za-z_]+ FMax
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return a.sample(s, float2(0.25), bias(1.0), min_lod_clamp(1.0), q);
}
