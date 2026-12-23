// EXPECT: valid
// An embedded sampler with no mip filter reads level 0 whatever level() says, so the offset is in level 0's texels.
// DISASM-MATCH: OpImageQuerySizeLod %v2uint %[0-9A-Za-z_]+ %uint_0
// DISASM-NOT: OpImageQueryLevels
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) {
  constexpr sampler s(filter::linear);
  o[0] = a.sample(s, float2(0.25), level(2.0), q);
}
