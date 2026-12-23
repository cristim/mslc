// EXPECT: error is [[viewport_array_index]], which has to be a uint
fragment float4 f(float v [[viewport_array_index]]) { return float4(v); }
