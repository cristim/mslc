// EXPECT: valid
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Location 0
// DISASM-CAPTURE: OpDecorate (%[0-9]+) Location 1
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpConstantComposite %_struct_[0-9]+ %uint_1[_0-9]*
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpConstantComposite %_struct_[0-9]+ %uint_2[_0-9]*
// DISASM-CAPTURE: (%[0-9]+) = OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtCentroid %[0-9]+
// DISASM-CAPTURE: InterpolateAtCentroid %[0-9]+[^%]+(%[0-9]+) = OpExtInst
// DISASM-MATCH-CAPTURED: OpCompositeConstruct %_struct_[0-9]+ %[0-9A-Za-z_]+ $3 $4
// DISASM-MATCH-CAPTURED: $5 = OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtCentroid $1
// DISASM-MATCH-CAPTURED: $6 = OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtCentroid $2
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpIEqual %bool %[0-9A-Za-z_]+ %uint_2[_0-9]*
// DISASM-MATCH-CAPTURED: OpSelect %v4float $7 $6 $5
//
// The first stage input after the position is number 1 and the next 2: each handle holds its own number, and the
// method takes the value of the input whose number the handle holds.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> a; interpolant<float4, interpolation::perspective> b; };
static float4 pick(interpolant<float4, interpolation::perspective> c) { return c.interpolate_at_centroid(); }
fragment float4 f(In in [[stage_in]]) { return pick(in.b); }
