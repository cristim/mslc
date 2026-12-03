// EXPECT: valid
// DISASM: BuiltIn Layer
// DISASM: BuiltIn ViewportIndex
//
// A vertex and a fragment function share one struct whose layer and viewport fields (a uchar, a [[flat]] uint
// and a [[user(...)]] one) have no Location. The pairing check that compares the two stages' Locations must
// skip them: they have none to compare.
#include <metal_stdlib>
using namespace metal;
struct V {
    float4 p [[position]];
    uchar layer [[render_target_array_index]];
    uint vp [[viewport_array_index]] [[flat]];
    float4 c [[user(tint)]];
};
vertex V vs_pair(uint vid [[vertex_id]])
{
    V o;
    o.p = float4(0.0, 0.0, 0.0, 1.0);
    o.layer = uchar(vid & 1u);
    o.vp = 0u;
    o.c = float4(1.0);
    return o;
}
fragment float4 fs_pair(V in [[stage_in]]) { return in.c + float(in.layer) + float(in.vp); }
