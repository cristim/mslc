// EXPECT: valid
// DISASM-MATCH: OpImageQuerySizeLod
// DISASM-MATCH: OpImageSampleExplicitLod .* Grad
// Apple accepts an offset that is computed; Vulkan's sample takes a constant one, so the coordinate moves by the offset in
// texels instead.
#include <metal_stdlib>
using namespace metal;
fragment float4 hit(texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return a.sample(s, float2(0.25), q);
}
