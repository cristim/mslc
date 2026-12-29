// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error a mesh function takes one metal::mesh value parameter
#include <metal_stdlib>
using namespace metal;
[[mesh]] void mesh_missing_output_rejected(uint index [[thread_index_in_threadgroup]]) {}
