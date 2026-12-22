// EXPECT: error (point_coord is taken by value; sample_mask, sample_id and primitive_id already refuse a reference)
fragment float4 f(thread float2& p [[point_coord]]) { p.x = 1.0; return float4(p, 0.0, 1.0); }
