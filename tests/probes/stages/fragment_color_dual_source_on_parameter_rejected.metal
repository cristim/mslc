// EXPECT: error unsupported attribute "index"
// Apple: 'index' attribute only applies to non-static data members.
fragment float4 fragment_color_dual_source_on_parameter_rejected(float4 fetched [[color(0), index(1)]]) {
	return fetched;
}
