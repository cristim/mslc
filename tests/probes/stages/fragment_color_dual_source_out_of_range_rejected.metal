// EXPECT: error 'index' attribute parameter is out of bounds: must be between 0 and 1
struct Out {
	float4 primary [[color(0), index(2)]];
};

fragment Out fragment_color_dual_source_out_of_range_rejected() {
	Out o;
	o.primary = float4(1.0);
	return o;
}
