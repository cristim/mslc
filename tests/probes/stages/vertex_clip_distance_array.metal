// EXPECT: valid
// DISASM: OpCapability ClipDistance
// DISASM: BuiltIn ClipDistance
// DISASM-MATCH: OpVariable %_ptr_Output__arr_float_uint_2 Output
// DISASM-NOT: Location
//
// A float[2] [[clip_distance]] field is the BuiltIn ClipDistance, an array of two floats. Apple writes the
// length after the attribute, float c [[clip_distance]] [2]. The field takes no Location.
struct VertexOut {
    float4 p [[position]];
    float clip [[clip_distance]] [2];
};

vertex VertexOut vertex_clip_distance_array(uint vid [[vertex_id]])
{
    VertexOut o;
    o.p = float4(0.0, 0.0, 0.0, 1.0);
    o.clip[0] = float(vid);
    o.clip[1] = 1.0 - float(vid);
    return o;
}
