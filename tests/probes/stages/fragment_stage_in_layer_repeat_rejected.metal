// EXPECT: error repeats [[render_target_array_index]]
struct I { uint x [[render_target_array_index]]; }; fragment float4 f(I i [[stage_in]], uint y [[render_target_array_index]]) { return float4(float(i.x + y)); }
