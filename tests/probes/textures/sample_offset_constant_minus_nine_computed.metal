// EXPECT: valid
// A folded -9 is below the range: the offset is computed, as before it was folded.
// DISASM-MATCH: OpImageQuerySizeLod
// DISASM-NOT: ConstOffset
#include <metal_stdlib>
using namespace metal;
constant int2 low = int2(-9, 0);
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.5), low);
}
