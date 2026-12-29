// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error is an array, which only [[clip_distance]] may use
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; float values[2]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_output_array_rejected(Mesh output) {}
