// EXPECT: valid
// All three components move, the sample takes the moved coordinate, and a gradient's length has three components.
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFAdd %v3float
// DISASM-MATCH-CAPTURED: OpImageSampleExplicitLod %v4float %[0-9A-Za-z_]+ $1 Grad
// DISASM-MATCH: OpImageQuerySizeLod %v3uint
// DISASM-MATCH: = OpFMul %v3float
// DISASM-MATCH: = OpFDiv %v3float
#include <metal_stdlib>
using namespace metal;
kernel void k(texture3d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int3& q [[buffer(0)]],
              constant float3& x [[buffer(1)]], constant float3& y [[buffer(2)]], device float4* o [[buffer(3)]]) {
  o[0] = a.sample(s, x, gradient3d(x, y), q);
}
