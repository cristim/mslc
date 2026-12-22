// EXPECT: valid
// as_type to a NaN does not fold; that is not an error in a const int2 or in an offset.
// DISASM-MATCH: OpImageQuerySizeLod
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(0)]]) {
  const int2 odd = int2(as_type<float>(0x7fc00000u), 0);
  o[0] = a.sample(s, float2(0.25), level(1), odd);
  o[1] = a.sample(s, float2(0.25), level(1), int2(as_type<float>(0x7fc00000u), 0));
}
