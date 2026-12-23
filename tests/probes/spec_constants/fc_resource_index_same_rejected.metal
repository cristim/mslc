// EXPECT: error the buffer index a + 2 is used by more than one parameter
// MSL 5.8.1.4. Two names for one constant plus one offset are one index.
#include <metal_stdlib>
using namespace metal;
constant int a [[function_constant(0)]];
constant int b = a + 2;
constant int c = a + 2;
kernel void k(device int *o [[buffer(b)]], device int *p [[buffer(c)]]) { o[0] = p[0]; }
