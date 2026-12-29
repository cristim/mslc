// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// REFLECT: "argument_types":
// REFLECT: "buffer_type": { "kind": "Struct", "type": "Arguments", "size": 32, "alignment": 8
// REFLECT: "name": "nested", "offset": 0, "argument_index": 1, "type_info": { "kind": "Array", "type": "Inner[2]", "size": 32, "alignment": 8, "array_length": 2, "stride": 16, "argument_index_stride": 3
// REFLECT: "name": "texture", "offset": 0, "argument_index": 1, "type_info": { "kind": "Texture"
// REFLECT: "name": "values", "offset": 8, "argument_index": 3, "type_info": { "kind": "Pointer"
// REFLECT: { "name": "nested[1].texture", "kind": "Texture", "id": 4
// REFLECT: { "name": "nested[1].values", "kind": "Pointer", "id": 6
#include <metal_stdlib>
using namespace metal;

struct Inner {
	texture2d<float, access::read> texture [[id(0)]];
	device const float* values [[id(2)]];
};

struct Arguments {
	array<Inner, 2> nested [[id(1)]];
};

kernel void reflectArgumentBuffer(constant Arguments& arguments [[buffer(0)]],
	device float* output [[buffer(1)]], uint index [[thread_position_in_grid]])
{
	output[index] = arguments.nested[0].values[index]
		+ arguments.nested[1].texture.read(uint2(index, 0)).x;
}
