// EXPECT: error attribute 'index' requires attribute 'color'
// Apple checks the attribute where the field is declared, so no stage has to use the struct.
struct Unused {
	float4 secondary [[index(1)]];
};

fragment float4 fragment_color_dual_source_unused_struct_without_color_rejected() {
	return float4(1.0);
}
