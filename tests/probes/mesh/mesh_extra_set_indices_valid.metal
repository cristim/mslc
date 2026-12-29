// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM: OpSetMeshOutputsEXT
// REFLECT: "max_total_threads_per_threadgroup": 32
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
struct PrimitiveOut { uint layer [[render_target_array_index]]; uint viewport [[viewport_array_index]]; uint primitive [[primitive_id]]; };
[[mesh, max_total_threads_per_threadgroup(32)]] void extra(mesh<VertexOut, PrimitiveOut, 4, 2, topology::triangle> output,
 uint index [[thread_index_in_threadgroup]]) {
 if (index < 4) output.set_vertex(index, { float4(float(index), 0.0, 0.0, 1.0) });
 if (index == 0) { output.set_indices(0, uint3(0, 1, 2)); output.set_indices(0, uchar4(0, 1, 2, 2)); output.set_indices(4, uchar2(1, 3));
  output.set_primitive(0, { 1, 2, 3 }); output.set_primitive(1, { 2, 3, 4 }); output.set_primitive_count(2); }
}
