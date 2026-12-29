// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh [[position]] field "position" must be a vertex float4
#include <metal_stdlib>
using namespace metal;
struct VertexOut { uint position [[position]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_position_type_rejected(Mesh output) {}
