// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn SampleMask
// DISASM-MATCH-CAPTURED: OpDecorate $1 Flat
// DISASM: OpVariable %_ptr_Input__arr_uint_uint_1 Input
// DISASM: OpCompositeExtract %uint
// MSL 5.2.3.4, Table 5.5, as a [[stage_in]] field.
struct I { uint m [[sample_mask]]; };
fragment float4 f(I i [[stage_in]]) { return float4(float(i.m)); }
