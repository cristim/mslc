// EXPECT: valid
// Zero gradients are level 0: the longer gradient is at least one texel before Log2.
// DISASM-MATCH: OpExtInst %float %[0-9A-Za-z_]+ FMax %[0-9A-Za-z_]+ %float_1
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]], device float4* o [[buffer(1)]]) {
  o[0] = a.sample(s, float2(0.25), gradient2d(float2(0), float2(0)), q);
}
