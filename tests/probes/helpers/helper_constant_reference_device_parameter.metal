// EXPECT: valid
// A device reference parameter is lowered, unlike the other address spaces a reference is refused in.
#include <metal_stdlib>
using namespace metal;
float read(device float &c) { return c; }
kernel void k(device float *o [[buffer(0)]]) { o[0] = read(o[1]); }
