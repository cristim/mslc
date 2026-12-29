// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh_grid_properties is a value parameter of an object function
#include <metal_stdlib>
using namespace metal;
[[object]] void object_grid_reference_rejected(mesh_grid_properties &grid) {}
