// EXPECT: error a vector is not implicitly converted to a vector of another component type
// MSL 2.24: no vector converts implicitly.
kernel void k(device bfloat3* a [[buffer(0)]], device float3* o [[buffer(1)]]) { float3 x = a[0]; o[0] = x; }
