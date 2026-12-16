// EXPECT: valid
// Apple compares a fetched colour with the outputs no function constant gates: the half4 primary source
// here, and not the gated float4 secondary one.
// DISASM-MATCH: OpDecorate %[0-9]+ InputAttachmentIndex 0
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 1
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
constant bool hasSecondary [[function_constant(0)]];

struct Out {
	half4 primary [[color(0)]];
	float4 secondary [[color(0), index(1), function_constant(hasSecondary)]];
};

fragment Out fragment_color_dual_source_framebuffer_fetch_gated_source(half4 fetched [[color(0)]]) {
	Out o;
	o.primary = fetched;
	o.secondary = float4(fetched);
	return o;
}
