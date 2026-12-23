// EXPECT: error repeats [[sample_mask]]
struct I { uint x [[sample_mask]]; }; fragment float4 f(I i [[stage_in]], uint y [[sample_mask]]) { return float4(float(i.x + y)); }
