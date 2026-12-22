// EXPECT: error a vector is not implicitly converted
// MSL 2.24: nothing converts to a bfloat vector but a cast.
kernel void k(device float3* a [[buffer(0)]]) { bfloat3 v = a[0]; }
