// EXPECT: error reuses [[color(0), index(0)]]
struct Out {
	float4 primary [[color(0)]];
	float4 duplicate [[color(0), index(0)]];
};

fragment Out fragment_color_dual_source_duplicate_rejected() {
	Out o;
	o.primary = float4(1.0);
	o.duplicate = float4(0.5);
	return o;
}
