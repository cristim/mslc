// EXPECT: valid
// A constant gather offset that is not written as literals is ConstOffset, which needs no ImageGatherExtended.
// DISASM-MATCH: OpImageGather .* ConstOffset
// DISASM-NOT: ImageGatherExtended
#include <metal_stdlib>
using namespace metal;
constant int2 corner = int2(1, 1);
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.gather(s, float2(0.25), corner);
}
