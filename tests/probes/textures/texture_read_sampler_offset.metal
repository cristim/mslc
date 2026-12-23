// EXPECT: valid
// DISASM: OpCapability ImageQuery
// DISASM-CAPTURE: (%[0-9]+) = OpImageQuerySizeLod %v2uint %[0-9]+ %uint_1[_0-9]*
// DISASM-CAPTURE: (%[0-9]+) = OpISub %int %[0-9]+ %int_1[_0-9]*
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %uint %[0-9]+ 1[^0-9]
// DISASM-MATCH-CAPTURED: OpCompositeExtract %uint $1 0[^0-9]
// DISASM-MATCH-CAPTURED: (%[0-9]+) = OpISub %int $3 %int_1
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeConstruct %v2int %[0-9]+ %[0-9]+[^ 0-9]
// DISASM: OpIAdd %v2int
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v2int %[0-9]+ SClamp
// DISASM-MATCH-CAPTURED: OpImageFetch %v4float %[0-9]+ $5 Lod
// DISASM-MATCH-CAPTURED: OpCompositeConstruct %v2int $2 %[0-9]+[^ 0-9]
// DISASM-MATCH-CAPTURED: SClamp %[0-9]+ %[0-9]+ $4[^0-9]
//
// MSL 4.1 6.13 lines 11391 to 11399 and 11793: read(sampler, int2 coord, int2 offset, lod) clamps coord + offset
// to the edge of the level read.
#include <metal_stdlib>
using namespace metal;
constexpr sampler s;
kernel void k(texture2d<float> t [[texture(0)]], device float4* o [[buffer(0)]], uint2 id [[thread_position_in_grid]])
{ o[id.x] = t.read(s, int2(id) - 1, int2(-2, 3), 1u); }
