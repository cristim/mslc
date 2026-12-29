// Copyright (C) 2026 Lubos Dolezel
// EXPECT: error an object or mesh function takes one [[payload]] parameter
#include <metal_stdlib>
using namespace metal;
struct Payload { uint value; };
[[object]] void object_duplicate_payload_rejected(object_data Payload &first [[payload]],
	object_data Payload &second [[payload]], mesh_grid_properties grid) {}
