// EXPECT: error has [[clip_distance]] after its length
// Negative control: Apple refuses "float c[2] [[clip_distance]]" with "'clip_distance' attribute cannot be
// applied to types"; the length goes after the attribute.
struct O { float4 p [[position]]; float c[2] [[clip_distance]]; };
vertex O vertex_clip_distance_length_before_attribute_rejected(uint vid [[vertex_id]]) { O o; o.p = float4(0.0); return o; }
