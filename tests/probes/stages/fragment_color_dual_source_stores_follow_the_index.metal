// EXPECT: valid
// The secondary source is field 0 and the primary one field 2: each store has to reach the variable
// carrying its own Index, and colour 1 and the depth carry none.
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 1
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
// The primary variable is the Location 0 one whose next decoration is the depth's, so it has no Index.
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Location 0[^O]*OpDecorate %gl_FragDepth
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %v4float %[0-9]+ 0
// DISASM-CAPTURE: (%[0-9]+) = OpCompositeExtract %v4float %[0-9]+ 2
// DISASM-MATCH-CAPTURED: OpStore $1 $3
// DISASM-MATCH-CAPTURED: OpStore $2 $4
// DISASM-NO-MATCH: OpDecorate %[0-9]+ Index 0
// DISASM-NO-MATCH: OpDecorate %[0-9]+ Index 1[^O]*OpDecorate %[0-9]+ Index 1
struct Out {
	float4 secondary [[color(0), index(1)]];
	int4 other [[color(1)]];
	float4 primary [[color(0)]];
	float depth [[depth(any)]];
};

fragment Out fragment_color_dual_source_stores_follow_the_index() {
	Out o;
	o.secondary = float4(0.5);
	o.other = int4(3);
	o.primary = float4(1.0);
	o.depth = 0.25;
	return o;
}
