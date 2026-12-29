// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: SpecId 0
#include <metal_stdlib>
using namespace metal;
struct V { float4 position [[position]]; };
using M = mesh<V, void, 1, 1, topology::point>;
[[mesh]] void mesh_threads_per_threadgroup_valid(M output,
	uint3 size [[threads_per_threadgroup]], uint index [[thread_index_in_threadgroup]]) {
	if (index == 0) {
		output.set_vertex(0, { float4(float(size.x)) });
		output.set_index(0, 0);
		output.set_primitive_count(1);
	}
}
