// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error metal::mesh topology must be topology::point, topology::line or topology::triangle
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using BadMesh = metal::mesh<VertexOut, void, 3, 1, uint>;
[[mesh]] void mesh_topology_type_rejected(BadMesh output) {}
