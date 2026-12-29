// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh [[clip_distance]] has more than eight entries
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; float clip [[clip_distance]] [9]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_clip_distance_count_rejected(Mesh output) {}
