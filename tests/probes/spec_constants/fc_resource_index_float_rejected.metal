// EXPECT: error only as a scalar integer function constant
// MSL 5.8.1.4. The constant has to be a scalar int or uint kind.
#include <metal_stdlib>
using namespace metal;
constant float a [[function_constant(0)]];
kernel void k(device int *o [[buffer(a)]]) { o[0] = 1; }
