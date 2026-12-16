// EXPECT: error 'index(1)' attribute cannot be specified with 'color(1)' attribute
struct Unused {
	float4 secondary [[color(1), index(1)]];
};

fragment float4 fragment_color_dual_source_unused_struct_nonzero_color_rejected() {
	return float4(1.0);
}
