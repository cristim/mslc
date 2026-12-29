// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error must be an object_data struct reference with [[payload]] in an object or mesh function
struct P { uint n; };
kernel void mesh_payload_wrong_stage_rejected(object_data P &p [[payload]]) {}
