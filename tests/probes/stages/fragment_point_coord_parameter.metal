// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn PointCoord
// DISASM-NO-MATCH: OpDecorate %[A-Za-z_0-9]+ Flat
// DISASM: OpVariable %_ptr_Input_v2float Input
// MSL 5.2.3.4, Table 5.5.
fragment float4 f(float2 p [[point_coord]]) { return float4(p, 0.0, 1.0); }
