// EXPECT valid: float4x4 * bfloat scales by the bfloat as a float (MSL 2.24 converts it implicitly); refused at e2fcf48d and not listed
#include <metal_stdlib>
using namespace metal;
kernel void k(device float4x4* m [[buffer(0)]], device bfloat* b [[buffer(1)]]) { m[0] = m[1] * b[0]; }
