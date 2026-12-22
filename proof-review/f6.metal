// EXPECT: valid; two SampleMask variables, one Input (Flat) and one Output; the one colour is Location 0
struct I { uint m [[sample_mask]]; };
struct O { uint m [[sample_mask]]; float4 c; };
fragment O f(I i [[stage_in]]) { O o; o.m = i.m & 1u; o.c = float4(1.0); return o; }
