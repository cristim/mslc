// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
#include <metal_stdlib>
using namespace metal;

kernel void writeFactors(device MTLTriangleTessellationFactorsHalf* triangles [[buffer(0)]],
	device MTLQuadTessellationFactorsHalf* quads [[buffer(1)]], uint index [[thread_position_in_grid]]) {
	triangles[index].edgeTessellationFactor[0] = half(1);
	triangles[index].edgeTessellationFactor[1] = half(2);
	triangles[index].edgeTessellationFactor[2] = half(3);
	triangles[index].insideTessellationFactor = half(4);
	quads[index].edgeTessellationFactor[0] = half(1);
	quads[index].edgeTessellationFactor[1] = half(2);
	quads[index].edgeTessellationFactor[2] = half(3);
	quads[index].edgeTessellationFactor[3] = half(4);
	quads[index].insideTessellationFactor[0] = half(5);
	quads[index].insideTessellationFactor[1] = half(6);
}
