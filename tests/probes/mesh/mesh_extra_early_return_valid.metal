// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// DISASM-COUNT-1: OpReturn
// DISASM: OpSetMeshOutputsEXT
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
[[mesh, max_total_threads_per_threadgroup(32)]] void earlyReturn(mesh<VertexOut, void, 3, 4, topology::triangle> output,
 uint index [[thread_index_in_threadgroup]]) {
 if (index >= 3) return;
 if (index < 3) output.set_vertex(index, { float4(float(index), 0.0, 0.0, 1.0) });
 if (index == 0) { output.set_index(0, 0); output.set_index(1, 1); output.set_index(2, 2); output.set_primitive_count(1); }
}
