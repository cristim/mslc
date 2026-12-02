// EXPECT: error has [[clip_distance]], which has to be a float or an array of float
// Negative control: Apple reports "type 'half[2]' is not valid for attribute 'clip_distance'".
struct O { float4 p [[position]]; half c [[clip_distance]] [2]; };
vertex O vertex_clip_distance_half_rejected(uint vid [[vertex_id]]) { O o; o.p = float4(0.0); return o; }
