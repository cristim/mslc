// EXPECT: valid
// The offset moves x and y by the level's width and height, and the sample takes the moved coordinate with the
// layer of the unmoved one.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpImageQuerySizeLod %v3uint %[0-9A-Za-z_]+ %uint_0
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFAdd %v2float
// DISASM-CAPTURE: OpVectorShuffle %v2float (%[0-9A-Za-z_]+) %[0-9A-Za-z_]+ 0 1
// DISASM-CAPTURE: OpImageSampleExplicitLod %v4float %[0-9A-Za-z_]+ (%[0-9A-Za-z_]+) Lod
// DISASM-MATCH-CAPTURED: OpVectorShuffle %v2uint $1 $1 0 1
// DISASM-MATCH-CAPTURED: = OpCompositeExtract %float $3 2
// DISASM-MATCH-CAPTURED: $4 = OpCompositeConstruct %v3float $2 %[0-9A-Za-z_]+
// DISASM-MATCH: = OpFDiv %v2float
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]],
              constant uint& layer [[buffer(1)]], device float4* o [[buffer(2)]]) {
  o[0] = a.sample(s, float2(0.25), layer, q);
}
