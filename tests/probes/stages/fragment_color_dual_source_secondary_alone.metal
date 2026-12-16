// EXPECT: valid
// Apple accepts the secondary source without a primary one.
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 1
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
// DISASM-MATCH-CAPTURED: OpEntryPoint Fragment %[0-9]+ "[a-z_]+" $1
// DISASM-NOT: Index 0
struct Out {
	float4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_secondary_alone() {
	Out o;
	o.secondary = float4(1.0);
	return o;
}
