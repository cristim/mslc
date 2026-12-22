// EXPECT: valid
// A function constant is given at pipeline creation: no fold, directly, through a const local or a derived constant.
// DISASM-MATCH: OpImageQuerySizeLod
// DISASM-NOT: ConstOffset
#include <metal_stdlib>
using namespace metal;
constant int fc [[function_constant(0)]];
constant int d = fc + 1;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(1)]]) {
  const int n = fc;
  const int2 v = int2(n, 0);
  o[0] = a.sample(s, float2(0.25), level(1), int2(fc, 0));
  o[1] = a.sample(s, float2(0.25), level(1), v);
  o[2] = a.sample(s, float2(0.25), level(1), int2(d, 0));
}
