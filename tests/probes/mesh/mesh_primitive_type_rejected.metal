// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error metal::mesh takes void or a declared struct as its primitive type
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using BadMesh = metal::mesh<VertexOut, uint, 3, 1, topology::triangle>;
[[mesh]] void mesh_primitive_type_rejected(BadMesh output) {}
