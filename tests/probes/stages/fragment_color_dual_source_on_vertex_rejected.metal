// EXPECT: error only valid on a fragment output
struct VertexOut {
	float4 position [[position]];
	float4 data [[index(0)]];
};

vertex VertexOut fragment_color_dual_source_on_vertex_rejected() {
	VertexOut o;
	o.position = float4(0.0);
	o.data = float4(1.0);
	return o;
}
