// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpCapability Tessellation
// DISASM: OpEntryPoint TessellationEvaluation
// DISASM-ENTRY-MODES: tri Triangles, SpacingEqual, VertexOrderCw, SignedZeroInfNanPreserve 32
// DISASM-ENTRY-MODES: quad Quads, SpacingEqual, VertexOrderCw, SignedZeroInfNanPreserve 32
// DISASM-ENTRY-MODES: open Quads, SpacingEqual, VertexOrderCw, SignedZeroInfNanPreserve 32
// DISASM-ENTRY-BUILTINS: tri Position, TessCoord
// DISASM-ENTRY-BUILTINS: quad Position, TessCoord
// DISASM-ENTRY-BUILTINS: open Position, TessCoord
// REFLECT: "patch_type": "triangle"
// REFLECT: "patch_control_point_count": 3
// REFLECT: { "kind": "PatchControlPointInput", "metal_index": 0, "location": 0, "name": "position" }
// REFLECT: { "kind": "PatchInput", "metal_index": 1, "location": 1, "name": "colour" }
// REFLECT: { "kind": "PatchBuiltin", "builtin": "instance_id", "location": 2
// REFLECT: { "kind": "PatchBuiltin", "builtin": "base_instance", "location": 3
// REFLECT: { "kind": "PatchBuiltin", "builtin": "patch_id", "location": 4
// REFLECT: { "kind": "PatchBuiltin", "builtin": "patch_id", "location": 0, "param_index": 1, "name": "patchID" }
#include <metal_stdlib>
using namespace metal;

struct ControlPoint {
	float4 position [[attribute(0)]];
};

struct PatchInput {
	patch_control_point<ControlPoint> points;
	float4 colour [[attribute(1)]];
};

struct Output {
	float4 position [[position]];
	float4 colour;
};

[[patch(triangle, 3)]] vertex Output tri(uint instance [[instance_id]],
	uint base [[base_instance]], PatchInput patch [[stage_in]],
	float3 coordinate [[position_in_patch]], uint patchID [[patch_id]]) {
	return { patch.points[0].position * coordinate.x
		+ patch.points[1].position * coordinate.y
		+ patch.points[2].position * coordinate.z,
		patch.colour + float4(patchID, instance, base, 0) };
}

[[patch(quad, 4)]] vertex Output quad(PatchInput patch [[stage_in]],
	float2 coordinate [[position_in_patch]]) {
	return { mix(mix(patch.points[0].position, patch.points[1].position, coordinate.x),
		mix(patch.points[2].position, patch.points[3].position, coordinate.x), coordinate.y),
		float4(patch.points.size()) };
}

[[patch(quad)]] vertex Output open(float2 coordinate [[position_in_patch]],
	uint patchID [[patch_id]]) {
	return { float4(coordinate, 0, 1), float4(patchID) };
}
