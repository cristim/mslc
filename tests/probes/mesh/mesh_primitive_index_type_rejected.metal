// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh primitive index built-ins must be scalar unsigned integers
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
struct PrimitiveOut { float primitive [[primitive_id]]; };
using Mesh = metal::mesh<VertexOut, PrimitiveOut, 3, 1, topology::triangle>;
[[mesh]] void mesh_primitive_index_type_rejected(Mesh output) {}
