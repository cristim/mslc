// EXPECT: error 'index(1)' attribute cannot be specified with 'color(1)' attribute
struct Out {
	float4 primary [[color(1)]];
	float4 secondary [[color(1), index(1)]];
};

fragment Out fragment_color_dual_source_nonzero_color_rejected() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = float4(0.5);
	return o;
}
