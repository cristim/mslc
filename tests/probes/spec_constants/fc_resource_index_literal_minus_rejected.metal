// EXPECT: error only as a scalar integer function constant
// MSL 5.8.1.4. A literal minus the constant is no offset.
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b = 8 - a;
kernel void k(device int *o [[buffer(b)]]) { o[0] = 1; }
