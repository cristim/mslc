// EXPECT: valid
//
// The vertex output carries the layer as a uint and the fragment input as a uchar. They have no Location and
// pair by BuiltIn rather than by name and type, so the stage pairing check has to skip them; read as ordinary
// fields it would report the two types as a mismatch.
#include <metal_stdlib>
using namespace metal;
struct VOut {
    float4 p [[position]];
    uint layer [[render_target_array_index]];
    float4 c;
};
struct FIn {
    float4 p [[position]];
    uchar layer [[render_target_array_index]];
    float4 c;
};
vertex VOut vs_types(uint vid [[vertex_id]])
{
    VOut o;
    o.p = float4(0.0, 0.0, 0.0, 1.0);
    o.layer = vid & 1u;
    o.c = float4(1.0);
    return o;
}
fragment float4 fs_types(FIn in [[stage_in]]) { return in.c + float(in.layer); }
