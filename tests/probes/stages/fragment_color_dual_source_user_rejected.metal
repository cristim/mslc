// EXPECT: error not valid on a fragment output
struct Out {
	float4 primary [[color(0)]];
	float4 secondary [[color(0), index(1), user(foo)]];
};

fragment Out fragment_color_dual_source_user_rejected() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = float4(0.5);
	return o;
}
