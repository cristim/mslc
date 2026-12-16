// EXPECT: valid
// Blend source 0 is every colour's own output, so Apple takes it on any colour.
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 0
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 3
// DISASM-NOT: Index 1
struct Out {
	float4 first [[color(0)]];
	float4 second [[color(3), index(0)]];
};

fragment Out fragment_color_dual_source_index_zero_on_other_color() {
	Out o;
	o.first = float4(1.0);
	o.second = float4(0.5);
	return o;
}
