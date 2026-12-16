// EXPECT: error has [[index(n)]], which is only valid on a fragment output
// Without the check the field would be read as a framebuffer fetch of colour 0.
struct In {
	float4 position [[position]];
	float4 fetched [[color(0), index(1)]];
};

fragment float4 fragment_color_dual_source_on_fragment_input_rejected(In in [[stage_in]]) {
	return in.fetched;
}
