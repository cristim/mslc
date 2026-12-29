// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error a mesh function takes one metal::mesh value parameter
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_output_reference_rejected(Mesh &output) {}
