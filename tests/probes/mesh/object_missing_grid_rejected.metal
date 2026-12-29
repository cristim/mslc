// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error an object function needs a mesh_grid_properties parameter
#include <metal_stdlib>
using namespace metal;
[[object]] void object_missing_grid_rejected(uint index [[thread_index_in_threadgroup]]) {}
