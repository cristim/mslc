// EXPECT: error only as a scalar integer function constant
// MSL 5.8.1.4. A product is no offset.
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b = a * 2;
kernel void k(device int *o [[buffer(b)]]) { o[0] = 1; }
