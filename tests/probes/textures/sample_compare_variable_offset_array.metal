// EXPECT: valid
// DISASM-MATCH: OpImageQuerySizeLod %v3uint
// DISASM-MATCH: OpImageSampleDrefExplicitLod .* Lod
#include <metal_stdlib>
using namespace metal;
kernel void k(depth2d_array<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]],
              device float* o [[buffer(1)]]) {
  o[0] = a.sample_compare(s, float2(0.25), 1u, 0.5f, level(0), q);
}
