// EXPECT valid (constant offsets in other spellings on an array): master refuses all; list which the branch still refuses
#include <metal_stdlib>
using namespace metal;
fragment float4 f(texture2d_array<float> b [[texture(1)]], sampler s [[sampler(0)]]) {
  constexpr int2 direct(1, 0);
  constexpr int2 braced{1, 0};
  return b.sample(s, float2(0.25), 0u, direct) + b.sample(s, float2(0.25), 0u, braced)
    + b.sample(s, float2(0.25), 0u, int2{1, 0});
}
