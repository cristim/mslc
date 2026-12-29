// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error center_perspective or center_no_perspective only
#include <metal_stdlib>
using namespace metal;

struct In {
	float3 b [[barycentric_coord, sample_perspective]];
};

fragment float4 bad(In in [[stage_in]]) {
	return float4(in.b, 1.0f);
}
