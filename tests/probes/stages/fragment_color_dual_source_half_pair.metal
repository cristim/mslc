// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 1
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
// DISASM-MATCH-CAPTURED: $1 = OpVariable %_ptr_Output_v4float Output
struct Out {
	half4 primary [[color(0)]];
	half4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_half_pair() {
	Out o;
	o.primary = half4(1.0);
	o.secondary = half4(0.5);
	return o;
}
