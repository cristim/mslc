// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// REFLECT-COUNT: 1 "imageblock":
// REFLECT-COUNT: 2 "argument_types":
// REFLECT-COUNT: 1 "optional_function_constant_indices": [0]
// REFLECT: "name": "nested", "offset": 0
// DISASM: SpecId
#include <metal_stdlib>
using namespace metal;

struct Cell {
	float value [[raster_order_group(0)]];
};

struct Nested {
	float value;
};

struct Output {
	Nested nested;
};

constant float offset [[function_constant(0)]];

kernel void storeCell(device Output& output [[buffer(0)]],
	imageblock<Cell> block, ushort2 local [[thread_position_in_threadgroup]])
{
	threadgroup_imageblock Cell* cell = block.data(local);
	cell->value = is_function_constant_defined(offset) ? offset : 1.0f;
	output.nested.value = cell->value;
}

kernel void storeValue(device float& output [[buffer(0)]])
{
	output = offset;
}
