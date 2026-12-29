// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error set_indices takes a vector of two to four indices
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_set_indices_scalar_rejected(Mesh output) { output.set_indices(0, 1); }
