// EXPECT: error an operator on a matrix and a bfloat is not lowered
// MSL 2.24, 3.1.
kernel void k(device float3* a [[buffer(0)]], device half3* h [[buffer(1)]]) { bfloat3 v = {}; a[0] = float3x3(1.0f) * v; }
