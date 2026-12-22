// EXPECT valid (master accepts): a NaN bit pattern in a const int2 initialiser must not throw out of the folder; o[1] uses it as a computed offset
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], device float4* o [[buffer(0)]]) {
  o[1] = a.sample(s, float2(0.25), level(0), int2(as_type<float>(0x7fc00000u), 0));
}
