// EXPECT valid, three ConstOffset: -8 and 7 are in range; int2(8,0)-int2(1) folds to (7,-1)
#include <metal_stdlib>
using namespace metal;
constant int2 lo = int2(-8, 7);
constant int2 up = int2(8, 0);
fragment float4 f(texture2d<float> a [[texture(0)]], texture2d_array<float> b [[texture(1)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.25), lo) + b.sample(s, float2(0.25), 0u, lo) + b.sample(s, float2(0.25), 0u, up - int2(1));
}
