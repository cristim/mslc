// EXPECT: error cannot also carry another attribute (flat is for the integer built-ins only)
struct I { float2 pc [[point_coord, flat]]; };
fragment float4 f(I i [[stage_in]]) { return float4(i.pc, 0.0, 1.0); }
