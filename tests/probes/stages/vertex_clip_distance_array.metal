// EXPECT: valid
// DISASM: Capability ClipDistance
// DISASM: BuiltIn ClipDistance
// DISASM-MATCH: OpTypeArray %float %uint_4
//
// A float[4] field with [[clip_distance]] (before the array suffix, as gpui's generated shaders write it) is the
// vertex output's ClipDistance builtin; the other fields keep their Locations.
#include <metal_stdlib>
using namespace metal;
struct VOut {
    float4 position [[position]];
    float2 uv;
    float clip_distance [[clip_distance]][4];
};
vertex VOut vertex_clip_distance_array(uint vid [[vertex_id]])
{
    VOut out;
    out.position = float4(float(vid), 0.0, 0.0, 1.0);
    out.uv = float2(1.0, 2.0);
    out.clip_distance[0] = 1.0;
    out.clip_distance[1] = 2.0;
    out.clip_distance[2] = 3.0;
    out.clip_distance[3] = 4.0;
    return out;
}
