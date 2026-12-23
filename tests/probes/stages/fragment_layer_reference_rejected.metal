// EXPECT: error is [[render_target_array_index]], which is taken by value
fragment float4 f(thread uint& l [[render_target_array_index]]) { return float4(float(l)); }
