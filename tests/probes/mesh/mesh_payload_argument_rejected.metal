// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error [[payload]] takes no argument
#include <metal_stdlib>
using namespace metal;
struct Payload { uint value; };
[[object]] void mesh_payload_argument_rejected(object_data Payload &payload [[payload(0)]], mesh_grid_properties grid) {}
