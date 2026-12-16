// EXPECT: error 'color' attachment 0 has different types on input (half4) and output (float4)
// The gated half4 primary source is skipped, so the fetch is compared with the float4 secondary one. The
// gated field is declared last: compared with it, the fetch would pass.
constant bool hasPrimary [[function_constant(0)]];

struct Out {
	float4 secondary [[color(0), index(1)]];
	half4 primary [[color(0), function_constant(hasPrimary)]];
};

fragment Out fragment_color_dual_source_framebuffer_fetch_gated_primary_rejected(half4 fetched [[color(0)]]) {
	Out o;
	o.secondary = float4(fetched);
	o.primary = fetched;
	return o;
}
