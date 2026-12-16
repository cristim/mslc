// EXPECT: valid
// Apple compares the types of a colour's two blend sources only when no function constant gates either.
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 1
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
// DISASM-MATCH-CAPTURED: $1 = OpVariable %_ptr_Output_v4int Output
constant bool hasSecondary [[function_constant(0)]];

struct Out {
	float4 primary [[color(0)]];
	int4 secondary [[color(0), index(1), function_constant(hasSecondary)]];
};

fragment Out fragment_color_dual_source_gated_type_mismatch() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = int4(1);
	return o;
}
