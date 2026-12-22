// EXPECT: error an integer vector cannot be combined with a bfloat
// MSL 2.24, 3.1.
kernel void k(device float3* a [[buffer(0)]], device half3* h [[buffer(1)]]) { bfloat3 v = {}; v = v + int3(1); }
