// EXPECT: error [[clip_distance]] with 9 entries, and Vulkan guarantees only 8
// Apple accepts 9; Vulkan promises 8 clip distances, so mslc refuses a module no device is promised to run.
struct O { float4 p [[position]]; float c [[clip_distance]] [9]; };
vertex O vertex_clip_distance_too_long_rejected(uint vid [[vertex_id]]) { O o; o.p = float4(0.0); return o; }
