// EXPECT valid with ushort constants 16256, 16258, 32640 and 1 (1.00390625 ties down, 1.01171875 ties up, 3.5e38 overflows, 1e-40 rounds to the smallest subnormal)
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat* o [[buffer(0)]]) { o[0] = 1.00390625bf; o[1] = 1.01171875bf; o[2] = 3.5e38bf; o[3] = 1e-40bf; }
