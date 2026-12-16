// EXPECT: error 'color' attachment 0 has different types on input (int4) and output (float4)
// Apple compares the fetched type with the colour's output at either blend source.
struct Out {
	float4 secondary [[color(0), index(1)]];
};

fragment Out fragment_color_dual_source_framebuffer_fetch_type_rejected(int4 fetched [[color(0)]]) {
	Out o;
	o.secondary = float4(fetched);
	return o;
}
