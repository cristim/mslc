// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OutputPoints
// DISASM: PrimitivePointIndicesEXT
#include <metal_stdlib>
using namespace metal;
struct V { float4 pos [[position]]; float2 uv; };
using PointMesh = metal::mesh<V, void, 4, 4, topology::point>;
[[mesh]] void meshPoints(PointMesh m, uint id [[thread_index_in_threadgroup]]) {
 if (id < 4) { m.set_vertex(id, { float4(float(id), 0, 0, 1), float2(0) }); m.set_index(id, uchar(id)); }
 if (id == 0) m.set_primitive_count(4);
}
