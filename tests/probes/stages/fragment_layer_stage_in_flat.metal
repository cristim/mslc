// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn Layer
// DISASM-MATCH-CAPTURED: OpDecorate $1 Flat
//
// A fragment function reads the layer through its [[stage_in]] struct. An integer fragment input is Flat
// (VUID-StandaloneSpirv-Flat-04744), and the BuiltIn Layer one is no exception.
struct V {
    float4 p [[position]];
    uint layer [[render_target_array_index]];
};

fragment float4 fragment_layer_stage_in_flat(V in [[stage_in]])
{
    return float4(float(in.layer));
}
