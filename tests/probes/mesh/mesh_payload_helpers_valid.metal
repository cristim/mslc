// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: TaskPayloadWorkgroupEXT
// DISASM: OpEmitMeshTasksEXT
#include <metal_stdlib>
using namespace metal;
struct Payload { uint value; };
static void writePayload(object_data Payload &p) { p.value = 7; }
static uint readPayload(const object_data Payload &p) { return p.value; }
[[object]] void mesh_payload_helpers_valid(object_data Payload &p [[payload]], mesh_grid_properties grid,
 uint id [[thread_index_in_threadgroup]]) {
 if (id == 0) { writePayload(p); grid.set_threadgroups_per_grid(uint3(readPayload(p), 1, 1)); }
}
