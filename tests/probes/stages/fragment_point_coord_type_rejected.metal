// EXPECT: error is [[point_coord]], which has to be a float2
fragment float4 f(float3 p [[point_coord]]) { return float4(p, 1.0); }
