// EXPECT: error which a vertex function's [[stage_in]] struct cannot carry
struct In { float4 p [[attribute(0)]]; uint layer [[render_target_array_index]]; };
struct V { float4 p [[position]]; };
vertex V vertex_stage_in_render_target_array_index_rejected(In in [[stage_in]])
{
    V o;
    o.p = in.p;
    return o;
}
