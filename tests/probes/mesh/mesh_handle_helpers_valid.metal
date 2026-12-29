// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpSetMeshOutputsEXT
#include <metal_stdlib>
using namespace metal;
struct V { float4 p [[position]]; };
using M = mesh<V, void, 1, 1, topology::point>;
static void byReference(M &m) { m.set_index(0, 0); }
static void byValue(M m) { m.set_vertex(0, { float4(0, 0, 0, 1) }); byReference(m); m.set_primitive_count(1); }
[[mesh]] void mesh_handle_helpers_valid(M m, uint id [[thread_index_in_threadgroup]]) { if (id == 0) byValue(m); }
