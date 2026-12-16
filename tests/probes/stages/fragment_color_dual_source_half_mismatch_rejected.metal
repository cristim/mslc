// EXPECT: error field "secondary" of "Out" has inconsistent type half4 for 'color(0)'
// Both are carried as a 32-bit float vector, so only the declared types tell them apart.
struct Out {
	float4 primary [[color(0)]];
	half4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_half_mismatch_rejected() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = half4(0.5);
	return o;
}
