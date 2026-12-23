// EXPECT: error is [[viewport_array_index]], which is taken by value
fragment float4 f(thread uint& v [[viewport_array_index]]) { return float4(float(v)); }
