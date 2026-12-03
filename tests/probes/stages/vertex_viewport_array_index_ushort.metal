// EXPECT: valid
// DISASM: OpCapability ShaderViewportIndex
// DISASM: BuiltIn ViewportIndex
// DISASM-NOT: OpCapability ShaderLayer
//
// A ushort [[viewport_array_index]] field is carried as the 32-bit uint the builtin is, and narrowed when read.
struct VertexOut {
    float4 p [[position]];
    ushort viewport [[viewport_array_index]];
};

vertex VertexOut vertex_viewport_array_index_ushort(uint vid [[vertex_id]])
{
    VertexOut o;
    o.p = float4(0.0, 0.0, 0.0, 1.0);
    o.viewport = ushort(vid & 1u);
    return o;
}
