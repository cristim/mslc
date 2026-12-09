// EXPECT: valid
// Apple's compiler accepts [[id(n)]] on a colour output and ignores it.
// DISASM-MATCH: OpDecorate %[0-9]+ Index 1
struct Out {
	float4 primary [[color(0)]];
	float4 secondary [[color(0), index(1), id(0)]];
};

fragment Out fragment_color_dual_source_id_rejected() {
	Out o;
	o.primary = float4(1.0);
	o.secondary = float4(0.5);
	return o;
}
