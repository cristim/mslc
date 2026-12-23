// EXPECT: valid
// DISASM: BuiltIn SampleMask
// DISASM-MATCH: OpDecorate %[A-Za-z_0-9]+ Location 0
// MSL 5.2.3.5: a sample mask is not a colour attachment, so the one colour field needs no [[color]].
struct I { uint m [[sample_mask]]; };
struct O { uint m [[sample_mask]]; float4 c; };
fragment O f(I i [[stage_in]]) { O o; o.m = i.m & 1u; o.c = float4(1.0); return o; }
