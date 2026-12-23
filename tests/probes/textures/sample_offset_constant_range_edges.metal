// EXPECT: valid
// -8 and 7 are in range, and a braced int2 is a constant too: all are ConstOffset on an array texture.
// DISASM-MATCH: ConstOffset
// DISASM-NOT: OpImageQuerySizeLod
#include <metal_stdlib>
using namespace metal;
constant int2 lo = int2(-8, 7);
fragment float4 hit(texture2d_array<float> b [[texture(0)]], sampler s [[sampler(0)]]) {
  constexpr int2 braced{1, 0};
  return b.sample(s, float2(0.25), 0u, lo) + b.sample(s, float2(0.25), 0u, braced) + b.sample(s, float2(0.25), 0u, int2{1, 0});
}
