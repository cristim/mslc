// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh_grid_properties is a value parameter of an object function
struct V { float4 p [[position]]; };
[[mesh]] void mesh_grid_wrong_stage_rejected(metal::mesh<V, void, 1, 1, metal::topology::point> m, mesh_grid_properties g) {}
