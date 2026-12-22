// EXPECT: dfdx, fwidth and an implicit-LOD sample after the demotion, in the same structured flow, no OpKill
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
fragment float4 fs(I i [[stage_in]], texture2d<float> t [[texture(0)]], sampler s [[sampler(0)]]) { if (i.uv.x > 0.5f) discard_fragment(); return t.sample(s, i.uv) + dfdx(i.uv.x) + fwidth(i.uv.y); }
