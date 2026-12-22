// EXPECT: error a vector is not implicitly converted to a vector of another component type
// MSL 2.24: no vector converts implicitly.
float3 f(bfloat3 x) { return x; }
kernel void k(device bfloat3* a [[buffer(0)]], device float3* o [[buffer(1)]]) { o[0] = f(a[0]); }
