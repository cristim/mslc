// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error metal::mesh has set_vertex, set_primitive, set_index, set_indices and set_primitive_count
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_unknown_member_rejected(Mesh output) { output.finish(); }
