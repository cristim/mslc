// EXPECT: error builtin "point_coord" is not available in a vertex function
vertex float4 v(float2 p [[point_coord]]) { return float4(p, 0.0, 1.0); }
