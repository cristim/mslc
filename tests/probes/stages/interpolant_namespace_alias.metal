// EXPECT: valid
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Input_v2float Input
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Input_float Input
// DISASM-MATCH-CAPTURED: OpDecorate $1 NoPerspective
// DISASM-NO-MATCH: OpDecorate %[0-9]+ (Centroid|Sample)
// DISASM-NO-MATCH: NoPerspective.*NoPerspective
// DISASM-MATCH-CAPTURED: OpExtInst %v2float %[0-9A-Za-z_]+ InterpolateAtCentroid $1
// DISASM-MATCH-CAPTURED: OpExtInst %float %[0-9A-Za-z_]+ InterpolateAtOffset $2 %[0-9A-Za-z_]+
// DISASM: OpFConvert %v2half
// DISASM: OpFConvert %half
// REFLECT: "name": "uv", "type": "half2"
// REFLECT: "name": "w", "type": "half"
//
// A half interpolant is a float Input, as a half varying is on the vertex side, narrowed after interpolation.
// no_perspective is NoPerspective on that variable only. The names are written through an alias of metal.
#include <metal_stdlib>
namespace m = metal;
struct In {
	float4 position [[position]];
	m::interpolant<half2, m::interpolation::no_perspective> uv;
	m::interpolant<half, m::interpolation::perspective> w;
};
fragment float4 f(In in [[stage_in]]) {
	half2 a = in.uv.interpolate_at_centroid();
	half b = in.w.interpolate_at_center();
	return float4(float2(a), float(b), 1.0);
}
