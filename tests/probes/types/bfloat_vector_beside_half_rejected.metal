// EXPECT: error an operator does not take a bfloat beside a half
// MSL 2.24, 3.1.
kernel void k(device float3* a [[buffer(0)]], device half3* h [[buffer(1)]]) { bfloat3 v = {}; a[0] = float3(v + h[0]); }
