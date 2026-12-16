// EXPECT: error field "secondary" of "Out" has inconsistent type int4 for 'color(0)'
struct Out {
	float4 primary [[color(0)]];
	int4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_scalar_mismatch_rejected() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = int4(1);
	return o;
}
