// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: Workgroup
// DISASM: OpControlBarrier
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
[[mesh]] void mesh_threadgroup_memory_valid(mesh<V, void, 1, 1, topology::point> m,
 uint id [[thread_index_in_threadgroup]]) {
 threadgroup uint shared[1];
 if (id == 0) shared[0] = 0;
 threadgroup_barrier(mem_flags::mem_threadgroup);
 if (id == 0) { m.set_vertex(0, { float4(shared[0]) }); m.set_index(0, 0); m.set_primitive_count(1); }
}
