// EXPECT: error has [[render_target_array_index]], which has to be a scalar uint, ushort or uchar
// Negative control: Apple rejects a float layer.
struct V { float4 p [[position]]; float layer [[render_target_array_index]]; };
vertex V vertex_render_target_array_index_float_rejected()
{
    V o;
    o.p = float4(0.0);
    o.layer = 0.0;
    return o;
}
