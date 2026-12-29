// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh [[primitive_culled]] field "culled" must be a primitive bool
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
struct PrimitiveOut { uint culled [[primitive_culled]]; };
using Mesh = metal::mesh<VertexOut, PrimitiveOut, 3, 1, topology::triangle>;
[[mesh]] void mesh_primitive_culled_type_rejected(Mesh output) {}
