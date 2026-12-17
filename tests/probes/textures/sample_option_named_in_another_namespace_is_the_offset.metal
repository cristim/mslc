// EXPECT: valid
// DISASM-MATCH: OpImageQuerySizeLod
// A function that merely shares an option's name in a namespace of the file is not the option: only
// metal::bias is, so ns::bias is read as the offset operand, an int2 that is computed.
#include <metal_stdlib>
namespace ns {
int2 bias(float x) { return int2(1, 1); }
}
fragment metal::float4 hit(metal::texture2d<float> a [[texture(0)]], metal::sampler s [[sampler(0)]]) {
  return a.sample(s, metal::float2(0.25), ns::bias(1.5));
}
