// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error attribute 'patch' control-point count must be between 1 and 32
#include <metal_stdlib>
using namespace metal;
struct Output { float4 position [[position]]; };
[[patch(triangle, 0)]] vertex Output bad(float3 coordinate [[position_in_patch]]) {
	return { float4(coordinate, 1) };
}
