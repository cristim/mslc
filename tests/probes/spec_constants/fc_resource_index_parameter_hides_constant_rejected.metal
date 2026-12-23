// EXPECT: error attribute "buffer" needs a constant integer argument
// MSL 5.8.1.4, issue #528: in the attribute itself the parameter does hide the function constant.
#include <metal_stdlib>
using namespace metal;
constant int c [[function_constant(0)]];
kernel void k(device int *c [[buffer(0)]], device int *o [[buffer(c)]]) { o[0] = c[0]; }
