// EXPECT: valid
// MSL 2.10, 6.13: bias(0) changes nothing, so every use of such a sampler is lowered, and calculate_unclamped_lod
// ignores every sampler parameter.
// DISASM: OpImageQueryLod
// DISASM: OpImageGather
// DISASM-NOT: Bias
#include <metal_stdlib>
using namespace metal;
float4 look(texture2d<float> t, sampler u) { return t.sample(u, float2(0.5)); }
fragment float4 f(float4 p [[position]], texture2d<float> t [[texture(0)]]) {
  constexpr sampler z(bias(0.0f));
  constexpr sampler s(bias(1.0f));
  return look(t, z) + t.gather(z, p.xy) + t.sample(z, p.xy, level(1)) + float4(t.calculate_unclamped_lod(s, p.xy));
}
