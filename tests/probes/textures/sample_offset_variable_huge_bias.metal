// EXPECT: valid
// bias(b) scales the gradients by 2^b, with b clamped to -32 to 32: an infinite scale times a zero derivative is NaN.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpExtInst %float %[0-9A-Za-z_]+ FClamp %[0-9A-Za-z_]+ %float_n32[_0-9]* %float_32[_0-9]*
// DISASM-MATCH-CAPTURED: OpExtInst %float %[0-9A-Za-z_]+ Exp2 $1
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return a.sample(s, float2(0.25), bias(200.0), q);
}
