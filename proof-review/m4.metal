// EXPECT valid, no ConstOffset: const locals with run-time initialisers in a loop
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(1)]]) {
  for (int i = 0; i < 3; ++i) {
    const int j = i - 1;
    const int2 v = int2(j, 1);
    o[i] = a.sample(s, float2(0.25), level(1), v * 2);
  }
}
