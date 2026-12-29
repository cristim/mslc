// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error metal::mesh takes a declared struct as its vertex type
#include <metal_stdlib>
using namespace metal;
using BadMesh = metal::mesh<uint, void, 3, 1, topology::triangle>;
[[mesh]] void mesh_vertex_type_rejected(BadMesh output) {}
