// EXPECT: error attribute 'index' requires attribute 'color'
struct Out {
	float4 secondary [[index(1)]];
};

fragment Out fragment_color_dual_source_without_color_rejected() {
	Out o;
	o.secondary = float4(1.0);
	return o;
}
