// EXPECT: valid
// DISASM: OpCompositeExtract %uint
// DISASM: OpIEqual %bool
// DISASM: OpSelect %v4float
// DISASM: OpFunctionCall
// REFLECT: "name": "a", "type": "float4"
// REFLECT: "name": "b", "type": "float4"
//
// Two inputs of one type: the value says which at run time, also through a conditional, a struct copy and
// helpers two fragment functions share. The vertex output of type T pairs with the interpolant.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct VOut { float4 position [[position]]; float4 a; float4 b; };
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> a; interpolant<float4, interpolation::perspective> b; };
static float4 wide(interpolant<float4, interpolation::perspective> c) { return c.interpolate_at_centroid(); }
static float4 both(In in) { return wide(in.a) + in.b.interpolate_at_center(); }
vertex VOut v(uint i [[vertex_id]]) { VOut o; o.position = float4(float(i)); o.a = o.position; o.b = o.position; return o; }
fragment float4 f(In in [[stage_in]], uint s [[sample_id]]) {
	In copy = in;
	auto chosen = s == 0 ? copy.a : in.b;
	return wide(chosen) + both(copy);
}
fragment float4 g(In in [[stage_in]]) { return both(in); }
