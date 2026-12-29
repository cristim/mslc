// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error metal::mesh vertex and primitive limits must be positive 32-bit values
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using BadMesh = metal::mesh<VertexOut, void, 0, 1, topology::triangle>;
[[mesh]] void mesh_zero_limit_rejected(BadMesh output) {}
