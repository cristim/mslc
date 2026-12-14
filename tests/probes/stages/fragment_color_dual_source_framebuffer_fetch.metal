// EXPECT: valid
// A fetch of colour 0 beside both of its blend sources, as Apple accepts.
// DISASM-MATCH: OpDecorate %[0-9]+ InputAttachmentIndex 0
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Index 1
// DISASM-MATCH-CAPTURED: OpDecorate $1 Location 0
// REFLECT: "kind": "InputAttachment", "metal_index": 0
struct Out {
	float4 primary [[color(0)]];
	float4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_framebuffer_fetch(float4 fetched [[color(0)]]) {
	Out o;
	o.primary = fetched;
	o.secondary = float4(0.5);
	return o;
}
