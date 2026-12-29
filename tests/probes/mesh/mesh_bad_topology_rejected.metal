// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error is not a namespace the file declares
struct V { float4 p [[position]]; };
using M = metal::mesh<V, void, 1, 1, topology::unknown>;
[[mesh]] void mesh_bad_topology_rejected(M m) {}
