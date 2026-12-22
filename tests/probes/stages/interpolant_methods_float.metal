// EXPECT: valid
// DISASM: OpCapability InterpolationFunction
// DISASM: OpCapability SampleRateShading
// DISASM-CAPTURE: (%[0-9]+) = OpVariable %_ptr_Input_v4float Input
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpConstantComposite %v2float %float_0_5 %float_0_5
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpFSub %v2float %[0-9A-Za-z_]+ %[0-9A-Za-z_]+
// DISASM-MATCH-CAPTURED: $3 = OpFSub %v2float %[0-9A-Za-z_]+ $2
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtOffset $1 $3
// DISASM-CAPTURE: (%[0-9A-Za-z_]+) = OpConstantNull %v2float
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtOffset $1 $4
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtCentroid $1
// DISASM-MATCH-CAPTURED: OpExtInst %v4float %[0-9A-Za-z_]+ InterpolateAtSample $1 %[0-9A-Za-z_]+
// DISASM-NO-MATCH: OpDecorate %[0-9A-Za-z_]+ (NoPerspective|Centroid|Sample)
// REFLECT: { "kind": "StageInput", "location": 0, "name": "color", "type": "float4" }
// REFLECT: { "kind": "StageInput", "location": 1, "name": "tint", "type": "float4" }
//
// MSL 6.12, table 6.22: each method interpolates the Input variable itself, never a loaded copy. The offset is
// from the pixel corner in Metal and from the centre in Vulkan, so 0.5 is subtracted.
#include <metal_stdlib>
#include <metal_interpolate>
using namespace metal;
struct In { float4 position [[position]]; interpolant<float4, interpolation::perspective> color; float4 tint [[center_perspective]]; };
fragment float4 f(In in [[stage_in]], uint s [[sample_id]]) {
	return in.color.interpolate_at_center() + in.color.interpolate_at_centroid() + in.color.interpolate_at_sample(s)
		+ in.color.interpolate_at_offset(float2(0.25, 0.75)) + in.tint;
}
