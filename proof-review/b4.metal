// EXPECT error a bfloat function constant is not lowered (never an OpSpecConstant of a struct type)
#include <metal_stdlib>
using namespace metal;
constant bfloat c [[function_constant(0)]];
kernel void k(device float* o [[buffer(0)]]) { o[0] = c; }
