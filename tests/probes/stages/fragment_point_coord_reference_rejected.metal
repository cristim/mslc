// EXPECT: error is [[point_coord]], which is taken by value
fragment float4 f(thread float2& p [[point_coord]]) { return float4(p, 0.0, 1.0); }
