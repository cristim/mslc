// EXPECT: error has [[front_facing]], which cannot also carry another attribute
struct I { bool x [[front_facing, flat]]; };
fragment float4 f(I i [[stage_in]]) { return float4(i.x ? 1.0 : 0.0); }
