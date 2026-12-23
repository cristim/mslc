// EXPECT: valid
// A constant outside -8 to 7 that is not a literal is not refused: the sample moves its coordinate and the gather
// takes the Offset operand, as for a computed offset. Apple's behaviour out of range is not measured.
// DISASM-MATCH: OpImageQuerySizeLod
// DISASM-MATCH: OpImageGather .* Offset
// DISASM-NOT: ConstOffset
#include <metal_stdlib>
using namespace metal;
constant int2 far = int2(4, 0);
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.5), far * 2) + a.gather(s, float2(0.5), far * 2);
}
