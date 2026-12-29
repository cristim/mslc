// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error mesh payload parameter "p" must be const
struct V { float4 p [[position]]; }; struct P { uint n; };
[[mesh]] void mesh_payload_mutable_mesh_rejected(metal::mesh<V, void, 1, 1, metal::topology::point> m, object_data P &p [[payload]]) {}
