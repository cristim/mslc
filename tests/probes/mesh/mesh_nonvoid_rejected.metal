// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error function returns void
#include <metal_stdlib>
using namespace metal;
struct VertexOut { float4 position [[position]]; };
using Mesh = metal::mesh<VertexOut, void, 3, 1, topology::triangle>;
[[mesh]] uint mesh_nonvoid_rejected(Mesh output) { return 1; }
