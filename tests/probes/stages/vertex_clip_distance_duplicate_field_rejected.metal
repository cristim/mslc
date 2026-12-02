// EXPECT: error has more than one [[clip_distance]] field
// Negative control: Apple refuses a returned struct with two clip distance fields ("invalid return type").
struct O { float4 p [[position]]; float c [[clip_distance]] [2]; float d [[clip_distance]]; };
vertex O vertex_clip_distance_duplicate_field_rejected(uint vid [[vertex_id]]) { O o; o.p = float4(0.0); return o; }
