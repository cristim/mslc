// Copyright (C) 2026 Lubos Dolezel
// EXPECT: valid
// REFLECT-COUNT: 2 "optional_function_constant_indices": [0]
// REFLECT-COUNT: 2 "name": "other", "type": "uint", "index": 1
#include <metal_stdlib>
using namespace metal;

constant int scale [[function_constant(0)]];
constant uint other [[function_constant(1)]];
constant bool enabled = is_function_constant_defined(scale) && scale > 0;

kernel void first(device uint* output [[buffer(0)]]) {
	*output = enabled ? other : 0;
}

kernel void second(device uint* output [[buffer(0)]]) {
	*output = enabled ? other : 1;
}
