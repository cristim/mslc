// EXPECT: valid
// MSL 2.10: a kernel has no derivatives, so a sample reads level 0, or the call's bias; the sampler's bias is not added
// (measured on Apple's GPU).
// DISASM-MATCH: OpImageSampleExplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Lod %float_0[^_]
// DISASM-MATCH: OpImageSampleExplicitLod %v4float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+ Lod %float_0_75
// DISASM-NOT: Bias
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> t [[texture(0)]], device float4 *o [[buffer(0)]]) {
  constexpr sampler s(bias(1.0f));
  o[0] = t.sample(s, float2(0.5));
  o[1] = t.sample(s, float2(0.5), bias(0.75f));
}
