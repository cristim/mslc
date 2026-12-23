// EXPECT: error only as a scalar integer function constant
// MSL 5.8.1.4. An expression written in the attribute is not folded.
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];

kernel void k(device int *o [[buffer(a + 1)]]) { o[0] = 1; }
