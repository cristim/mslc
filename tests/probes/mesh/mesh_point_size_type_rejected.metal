// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh [[point_size]] must be a vertex float
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; uint size [[point_size]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_point_size_type_rejected(Mesh output) {}
