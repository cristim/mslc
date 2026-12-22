// EXPECT error: case label is not a constant expression.
#include <metal_stdlib>
using namespace metal;
constant int2 v [[function_constant(0)]];
constant int2 d = v + 1;
kernel void k(device int* out [[buffer(0)]]) { switch (out[1]) { case d.x: out[0] = 1; break; default: out[0] = 2; } }
