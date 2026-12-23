// EXPECT: error repeats [[front_facing]]
struct I { bool x [[front_facing]]; }; fragment float4 f(bool y [[front_facing]], I i [[stage_in]]) { return float4(float(i.x && y)); }
