// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error an object function takes one mesh_grid_properties parameter
#include <metal_stdlib>
using namespace metal;
[[object]] void object_duplicate_grid_rejected(mesh_grid_properties first, mesh_grid_properties second) {}
