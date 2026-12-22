// EXPECT: error repeats [[viewport_array_index]] (parameter first, field second)
struct I { ushort v [[viewport_array_index]]; };
fragment float4 f(uint y [[viewport_array_index]], I i [[stage_in]]) { return float4(float(i.v + y)); }
