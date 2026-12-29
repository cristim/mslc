// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: ClipDistance
#include <metal_stdlib>
using namespace metal;
struct VertexOut {
	float4 position [[position]];
	float clip [[clip_distance]] [2];
};
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_clip_distance_valid(Mesh output, uint index [[thread_index_in_threadgroup]]) {
	if (index < 3) output.set_vertex(index, { float4(float(index), 0.0, 0.0, 1.0), { -1.0, 1.0 } });
	if (index == 0) {
		output.set_indices(0, uchar3(0, 1, 2));
		output.set_primitive_count(1);
	}
}
