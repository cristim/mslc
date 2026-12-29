// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh [[clip_distance]] must be a vertex float or float array
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; uint clip [[clip_distance]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_clip_distance_type_rejected(Mesh output) {}
