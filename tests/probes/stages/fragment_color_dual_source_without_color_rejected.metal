// EXPECT: error has [[index(n)]] without [[color(m)]]
struct Out {
	float4 secondary [[index(1)]];
};

fragment Out fragment_color_dual_source_without_color_rejected() {
	Out o;
	o.secondary = float4(0.5);
	return o;
}
