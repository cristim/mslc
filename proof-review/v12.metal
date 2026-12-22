// EXPECT error
// A vector list takes scalars, and a bfloat2 piece does not become a lane of a bfloat3.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* o [[buffer(0)]], device bfloat2* a [[buffer(1)]]) { bfloat3 v = { a[0], 1.0bf }; o[0] = v; }
