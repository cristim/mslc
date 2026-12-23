// EXPECT: valid
// A literal level(0) needs no level query.
// DISASM-MATCH: OpImageQuerySizeLod %v2uint %[0-9A-Za-z_]+ %uint_0
// DISASM-NOT: OpImageQueryLevels
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) {
  o[0] = a.sample(s, float2(0.25), level(0), q);
}
