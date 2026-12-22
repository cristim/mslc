// EXPECT: valid; the fragment function ends in OpReturn after the demotion, with no OpUnreachable
#include <metal_stdlib>
using namespace metal;
struct I { float4 p [[position]]; float2 uv; };
fragment float4 fs(I i [[stage_in]]) { if (i.p.x > 0) return float4(1); discard_fragment(); }
