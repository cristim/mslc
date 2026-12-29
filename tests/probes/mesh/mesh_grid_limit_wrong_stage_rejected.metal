// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error only applies to object functions
struct V { float4 p [[position]]; };
[[mesh, max_total_threadgroups_per_mesh_grid(4)]] void mesh_grid_limit_wrong_stage_rejected(metal::mesh<V, void, 1, 1, topology::point> m) {}
