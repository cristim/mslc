// EXPECT: error a vector is not implicitly converted
// MSL 2.24: a bfloat does not convert to half.
kernel void k(device half3* a [[buffer(0)]]) { bfloat3 v = {}; a[0] = v; half3 h = v; }
