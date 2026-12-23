// EXPECT: error only as a scalar integer function constant
// MSL 5.8.1.4. The second operand has to be a literal.
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b = a + a;
kernel void k(device int *o [[buffer(b)]]) { o[0] = 1; }
