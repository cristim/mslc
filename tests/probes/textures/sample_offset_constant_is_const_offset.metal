// EXPECT: valid
// MSL 6.13: an offset is an int2 or int3 value. A constant one that is not written as literals is the ConstOffset
// operand too, on the array and 3D textures that take no computed offset.
// DISASM-MATCH: OpImageSampleExplicitLod .* Lod\|ConstOffset
// DISASM-MATCH: OpImageSampleImplicitLod .* ConstOffset
// DISASM-MATCH: ConstantComposite %v3int
// DISASM-NOT: OpImageQuerySizeLod
#include <metal_stdlib>
using namespace metal;
constant int2 plain = int2(1, 0);
constant constexpr int2 braced = {0, 1};
constant int3 deep = int3(1, 0, -1);
constant int one = 1;
kernel void k(texture2d<float> a [[texture(0)]], texture2d_array<float> b [[texture(1)]], texture3d<float> c [[texture(2)]],
              sampler s [[sampler(0)]], device float4* o [[buffer(0)]]) {
  const int2 local = int2(one, -one);
  constexpr int2 sum = braced + int2(1);
  o[0] = a.sample(s, float2(0.25), plain);
  o[1] = a.sample(s, float2(0.25), braced * 2);
  o[2] = a.sample(s, float2(0.25), int2(1) + int2(one));
  o[3] = a.sample(s, float2(0.25), -local);
  o[4] = b.sample(s, float2(0.25), 0u, sum);
  o[5] = c.sample(s, float3(0.5), deep);
}
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.25), plain);
}
