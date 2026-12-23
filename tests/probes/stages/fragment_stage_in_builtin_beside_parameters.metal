// EXPECT: valid
// DISASM: BuiltIn FrontFacing
// DISASM: BuiltIn PrimitiveId
// DISASM: BuiltIn Layer
// One struct for both stages keeps working, with fragment-only built-ins taken as parameters beside it.
struct V { float4 p [[position]]; uint layer [[render_target_array_index]]; float a; };
vertex V v() { V o; o.p = float4(0.0); o.layer = 0; o.a = 1.0; return o; }
fragment float4 f(V i [[stage_in]], bool front [[front_facing]], uint prim [[primitive_id]]) {
	return float4(i.a, float(prim + i.layer), front ? 1.0 : 0.0, 1.0);
}
