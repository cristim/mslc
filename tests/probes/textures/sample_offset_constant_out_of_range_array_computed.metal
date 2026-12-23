// EXPECT: valid
// A constant out of range moves the coordinate on an array texture too.
// DISASM-NOT: ConstOffset
// DISASM-MATCH: OpImageSampleExplicitLod .* Grad
#include <metal_stdlib>
using namespace metal;
constant int2 far = int2(8, 0);
fragment float4 hit(texture2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]]) {
  return a.sample(s, float2(0.5), 0u, far);
}
