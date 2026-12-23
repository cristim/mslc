// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24, 3.1.
kernel void k(device float3* a [[buffer(0)]], device half3* h [[buffer(1)]]) { bfloat3 v = {}; v = v * a[0].x; }
