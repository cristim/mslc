// EXPECT: error parameter "p" has no [[buffer(n)]], and another parameter's buffer index is a function constant
// MSL 5.8.1.4. The lowest free index would depend on the constant.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(device int *o [[buffer(c)]], device int *p) { o[0] = p[0]; }
