// EXPECT: valid
// DISASM: BuiltIn ClipDistance
// DISASM-MATCH: OpVariable %_ptr_Output__arr_float_uint_1 Output
// DISASM-MATCH: OpCompositeConstruct %_arr_float_uint_1 %
//
// A scalar float [[clip_distance]] field is one clip distance: Apple accepts it, and ClipDistance is
// an array in SPIR-V, so the value is wrapped in an array of one on the way out.
struct VertexOut {
    float4 p [[position]];
    float clip [[clip_distance]];
};

vertex VertexOut vertex_clip_distance_scalar(uint vid [[vertex_id]])
{
    VertexOut o;
    o.p = float4(0.0, 0.0, 0.0, 1.0);
    o.clip = float(vid) - 0.5;
    return o;
}
