// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpCapability FragmentBarycentricKHR
// DISASM: OpExtension "SPV_KHR_fragment_shader_barycentric"
// DISASM: BuiltIn BaryCoordKHR
// DISASM: BuiltIn BaryCoordNoPerspKHR
// DISASM: OpFSub %float %float_1
#include <metal_stdlib>
using namespace metal;

fragment float4 bary3(float3 b [[barycentric_coord]]) {
	return float4(b, 1.0f);
}

fragment float4 bary2(float2 b [[barycentric_coord]]) {
	return float4(b, 0.0f, 1.0f);
}

struct NoPerspective {
	float3 b [[barycentric_coord, center_no_perspective]];
};

struct Perspective {
	float2 b [[barycentric_coord, center_perspective]];
};

fragment float4 baryNoPerspective(NoPerspective in [[stage_in]]) {
	return float4(in.b, 1.0f);
}

fragment float4 baryPerspective(Perspective in [[stage_in]]) {
	return float4(in.b, 0.0f, 1.0f);
}
