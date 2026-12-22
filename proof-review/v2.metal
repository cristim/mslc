// EXPECT valid
// Pointer expressions, a conditional pointer among them: each load is of a ushort array and is converted.
#include <metal_stdlib>
using namespace metal;
kernel void k(device bfloat3* a [[buffer(0)]], device packed_bfloat3* p [[buffer(1)]], device float* o [[buffer(2)]]) {
    o[0] = (o[1] > 0 ? a : a + 1)->x;
    o[1] = (o[2] > 0 ? p : p + 1)->z;
    o[2] = (o[3] > 0 ? a : a + 1)[1].y;
    o[3] = float3((*(p + 1)).zyx).x;
}
