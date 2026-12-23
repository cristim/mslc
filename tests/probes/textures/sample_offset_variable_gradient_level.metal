// EXPECT: valid
// With gradients the level is log2 of the longer gradient in texels of level 0.
// DISASM-MATCH: OpExtInst %float %[0-9A-Za-z_]+ Length
// DISASM-MATCH: OpExtInst %float %[0-9A-Za-z_]+ Log2
// DISASM-MATCH: OpImageQueryLevels
#include <metal_stdlib>
using namespace metal;
kernel void k(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]],
              device float4* o [[buffer(1)]]) {
  o[0] = a.sample(s, float2(0.25), gradient2d(float2(0.5, 0.0), float2(0.0, 0.5)), q);
}
