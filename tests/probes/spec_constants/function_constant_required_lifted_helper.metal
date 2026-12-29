// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// REFLECT-COUNT: 2 "optional_function_constant_indices": [0]
#include <metal_stdlib>
using namespace metal;

constant uint offset [[function_constant(0)]];

auto selectedOffset(uint fallback)
{
	return is_function_constant_defined(offset) ? offset : fallback;
}

kernel void first(device uint* out [[buffer(0)]])
{
	uint value = {{ 1u, selectedOffset(2u) }};
	*out = value + selectedOffset(3u);
}

kernel void second(device uint* out [[buffer(0)]])
{
	*out = selectedOffset(4u);
}
