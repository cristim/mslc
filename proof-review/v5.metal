// EXPECT error
// MSL 2.24: a bfloat3 constant does not convert implicitly to float3, at program scope either.
#include <metal_stdlib>
using namespace metal;
constant float3 c = bfloat3(1.0bf);
kernel void k(device float3* o [[buffer(0)]]) { o[0] = c; }
