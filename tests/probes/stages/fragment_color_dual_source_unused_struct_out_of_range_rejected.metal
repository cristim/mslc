// EXPECT: error 'index' attribute parameter is out of bounds: must be between 0 and 1
struct Unused {
	float4 secondary [[color(0), index(2)]];
};

fragment float4 fragment_color_dual_source_unused_struct_out_of_range_rejected() {
	return float4(1.0);
}
