// EXPECT: error has more than one [[render_target_array_index]] field
struct V { float4 p [[position]]; uint a [[render_target_array_index]]; uint b [[render_target_array_index]]; };
vertex V vertex_render_target_array_index_duplicate_rejected()
{
    V o;
    o.p = float4(0.0);
    o.a = 0u;
    o.b = 0u;
    return o;
}
