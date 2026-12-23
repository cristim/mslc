// EXPECT: valid
// An implicit 3D sample: the derivatives of the unmoved coordinate, scaled by 2^bias, with three components.
// DISASM-CAPTURE: OpImageQueryLod %v2float %[0-9A-Za-z_]+ (%[0-9A-Za-z_]+)
// DISASM-MATCH-CAPTURED: OpDPdx %v3float $1
// DISASM-MATCH-CAPTURED: OpDPdy %v3float $1
// DISASM-MATCH: OpVectorTimesScalar %v3float
// DISASM-MATCH: OpImageSampleExplicitLod .* Grad\|MinLod
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; float3 uv; };
fragment float4 f(V in [[stage_in]], texture3d<float> v [[texture(0)]], sampler s [[sampler(0)]],
                  constant int3& q [[buffer(0)]]) {
  return v.sample(s, in.uv, bias(2.0f), min_lod_clamp(1.0f), q);
}
