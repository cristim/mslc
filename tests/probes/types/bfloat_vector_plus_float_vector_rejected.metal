// EXPECT: error a bfloat vector is not converted implicitly to a float one
// MSL 2.24: no vector converts implicitly.
kernel void k(device bfloat3* a [[buffer(0)]], device float3* o [[buffer(1)]]) { o[0] = a[0] + o[1]; }
