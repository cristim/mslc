// EXPECT: error field "primary" of "Out" has inconsistent type float4 for 'color(0)'
// The secondary source is declared first here, so the check does not depend on the order.
struct Out {
	float3 secondary [[color(0), index(1)]];
	float4 primary [[color(0), index(0)]];
};

fragment Out fragment_color_dual_source_width_mismatch_rejected() {
	Out o;
	o.secondary = float3(1.0);
	o.primary = float4(0.5);
	return o;
}
