// EXPECT: error is [[front_facing]], which has to be a bool
struct I { uint x [[front_facing]]; }; fragment float4 f(I i [[stage_in]]) { return float4(float(i.x)); }
