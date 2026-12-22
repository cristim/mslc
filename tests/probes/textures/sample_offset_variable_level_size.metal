// EXPECT: valid
// A computed offset at level(l) is divided by the size of the nearest level to l within the image's levels.
// DISASM-MATCH: OpImageQueryLevels
// DISASM-MATCH: OpExtInst %float %[0-9A-Za-z_]+ FClamp
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpConvertFToU %uint
// DISASM-MATCH-CAPTURED: OpImageQuerySizeLod %v2uint %[0-9A-Za-z_]+ $1
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]],
              constant float& l [[buffer(1)]], device float4* o [[buffer(2)]]) {
  o[0] = a.sample(s, float2(0.25), level(l), q);
}
