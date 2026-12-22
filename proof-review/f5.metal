// EXPECT: error (viewport_array_index by reference)
fragment float4 f(thread uint& v [[viewport_array_index]]) { return float4(float(v)); }
