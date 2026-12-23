// EXPECT: error has [[point_coord]], which is not valid on a vertex input
struct V { float2 x [[point_coord]]; }; vertex float4 v(V i [[stage_in]]) { return float4(i.x, 0.0, 1.0); }
