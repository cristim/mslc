// EXPECT: error a bfloat vector is not converted implicitly to a float one
// MSL 2.24, 3.1.
kernel void k(device float3* a [[buffer(0)]], device half3* h [[buffer(1)]]) { bfloat3 v = {}; v += a[0]; }
