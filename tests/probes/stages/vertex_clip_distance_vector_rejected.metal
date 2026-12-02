// EXPECT: error has [[clip_distance]], which has to be a float or an array of float
// Negative control: Apple reports "type 'float2' is not valid for attribute 'clip_distance'".
struct O { float4 p [[position]]; float2 c [[clip_distance]]; };
vertex O vertex_clip_distance_vector_rejected(uint vid [[vertex_id]]) { O o; o.p = float4(0.0); return o; }
