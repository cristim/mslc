// EXPECT: error 'index(1)' attribute cannot be specified with 'color(7)' attribute
struct Out {
	float4 secondary [[index(1), color(7)]];
};

fragment Out fragment_color_dual_source_nonzero_color_index_first_rejected() {
	Out o;
	o.secondary = float4(1.0);
	return o;
}
