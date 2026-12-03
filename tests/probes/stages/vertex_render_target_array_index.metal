// EXPECT: valid
// DISASM: OpCapability ShaderLayer
// DISASM: BuiltIn Layer
// DISASM-NOT: OpCapability ShaderViewportIndex
//
// A uint [[render_target_array_index]] field of a vertex output is the BuiltIn Layer. It takes no Location,
// so the one Location left is the float4 after it.
struct VertexOut {
    float4 p [[position]];
    uint layer [[render_target_array_index]];
    float4 c;
};

vertex VertexOut vertex_render_target_array_index(uint iid [[instance_id]])
{
    VertexOut o;
    o.p = float4(0.0, 0.0, 0.0, 1.0);
    o.layer = iid & 3u;
    o.c = float4(1.0);
    return o;
}
