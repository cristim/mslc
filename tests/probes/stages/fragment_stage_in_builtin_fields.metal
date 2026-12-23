// EXPECT: valid
// DISASM: OpCapability Geometry
// DISASM: OpCapability SampleRateShading
// DISASM: BuiltIn FrontFacing
// DISASM: BuiltIn PointCoord
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn PrimitiveId
// DISASM-MATCH-CAPTURED: OpDecorate $1 Flat
// DISASM-CAPTURE: OpDecorate (%[A-Za-z_0-9]+) BuiltIn SampleId
// DISASM-MATCH-CAPTURED: OpDecorate $2 Flat
// REFLECT: "kind": "StageInput", "location": 0, "name": "a"
// REFLECT: "kind": "StageInput", "location": 1, "name": "b"
// REFLECT-NOT: "location": 2
// MSL 5.7.1: rasterizer built-ins in the [[stage_in]] struct need no member in the vertex return type.
struct VOut { float4 p [[position]]; float a; float b; };
struct FIn {
	bool front [[front_facing]];
	float4 p [[position]];
	float a;
	float2 pc [[point_coord]];
	uint prim [[primitive_id]];
	uint sid [[sample_id, flat]];
	float b;
};
vertex VOut v() { VOut o; o.p = float4(0.0); o.a = 1.0; o.b = 2.0; return o; }
fragment float4 f(FIn i [[stage_in]]) {
	return float4(i.a + i.b, i.pc.x, float(i.prim + i.sid), i.front ? 1.0 : 0.0);
}
