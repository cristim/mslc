// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: a float broadcasts into a bfloat vector only through a constructor.
kernel void k(device float3* a [[buffer(0)]]) { bfloat3 v = a[0].x; }
