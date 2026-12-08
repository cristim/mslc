// EXPECT: valid
// DISASM-MATCH: OpDecorate %[0-9]+ Location 0
// DISASM-MATCH: OpDecorate %[0-9]+ Index 0
// DISASM-MATCH: OpDecorate %[0-9]+ Index 1
struct Out {
	float4 primary [[color(0), index(0)]];
	float4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_explicit_zero() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = float4(0.5);
	return o;
}
