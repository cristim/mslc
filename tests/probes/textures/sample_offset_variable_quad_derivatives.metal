// EXPECT: valid
// A bias or min_lod_clamp that differs inside a quad moves each pixel differently, so the sample takes the unmoved
// coordinate's derivatives: bias scales them, min_lod_clamp stays MinLod.
// DISASM-CAPTURE: OpImageQueryLod %v2float %[0-9A-Za-z_]+ (%[0-9A-Za-z_]+)
// DISASM-MATCH-CAPTURED: OpDPdx %v2float $1
// DISASM-MATCH-CAPTURED: OpDPdy %v2float $1
// DISASM-MATCH: OpVectorTimesScalar %v2float
// DISASM-MATCH: OpImageSampleExplicitLod .* Grad\|MinLod
// DISASM-NOT: OpImageSampleImplicitLod
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; float2 uv; };
fragment float4 hit(V in [[stage_in]], texture2d<float> a [[texture(0)]], sampler s [[sampler(0)]], constant int2& q [[buffer(0)]]) {
  return a.sample(s, in.uv, bias(float(uint(in.p.x) & 1u)), q) + a.sample(s, in.uv, min_lod_clamp(float(uint(in.p.x) & 1u)), q);
}
