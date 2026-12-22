// EXPECT: discard without break falls through to case 1 (OpBranch from the demoted block to that label), all merges valid
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
fragment float4 fs(I i [[stage_in]], device uint* o [[buffer(0)]]) { switch (int(i.p.x)) { case 0: discard_fragment(); case 1: o[1] = 1u; break; case 2: discard_fragment(); break; default: o[2] = 2u; } return float4(1); }
