// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OutputTrianglesEXT
// DISASM: OpSetMeshOutputsEXT
// DISASM: PerPrimitiveEXT
// REFLECT: "payload_memory_length": 80
#include <metal_stdlib>
using namespace metal;
struct V { float4 pos [[position]]; float2 uv; };
struct P { float4 color [[flat]]; bool culled [[primitive_culled]]; };
struct Payload { float4 offsets[4]; uint n; };
using TriMesh = metal::mesh<V, P, 4, 2, topology::triangle>;
static void quadShape(TriMesh m, float4 o, float4 c, bool culled) {
 for (uint i = 0; i < 4; i++) { float2 p = float2(i & 1, i >> 1); m.set_vertex(i, { float4(p * 0.5, 0, 1) + o, p }); }
 for (uint i = 0; i < 6; i++) m.set_index(i, uchar("\0\1\2\2\1\3"[i]));
 m.set_primitive(0, { c, false }); m.set_primitive(1, { c, culled }); m.set_primitive_count(2);
}
[[mesh]] void meshFromPayload(TriMesh m, const object_data Payload &pl [[payload]], uint id [[thread_index_in_threadgroup]], uint3 tg [[threadgroup_position_in_grid]]) {
 if (id == 0) quadShape(m, pl.offsets[tg.x], float4(tg.x / 4.0, 1, 0, 1), true);
}
