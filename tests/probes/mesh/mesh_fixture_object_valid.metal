// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpEntryPoint TaskEXT
// DISASM: OpEmitMeshTasksEXT
// REFLECT: "stage": "object"
// REFLECT: "payload_memory_length": 80
#include <metal_stdlib>
using namespace metal;
struct Payload { float4 offsets[4]; uint n; };
[[object, max_total_threadgroups_per_mesh_grid(4)]] void obj(object_data Payload &pl [[payload]], mesh_grid_properties g,
 constant float4 *off [[buffer(0)]], uint id [[thread_index_in_threadgroup]], uint3 tg [[threadgroup_position_in_grid]]) {
 if (id == 0) { for (uint i = 0; i < 4; i++) pl.offsets[i] = off[tg.x * 4 + i]; pl.n = 4; g.set_threadgroups_per_grid(uint3(4, 1, 1)); }
}
