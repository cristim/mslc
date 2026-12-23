// EXPECT: error has [[point_coord]], which cannot also carry another attribute
struct I { float2 pc [[point_coord, flat]]; };
fragment float4 f(I i [[stage_in]]) { return float4(i.pc, 0.0, 1.0); }
