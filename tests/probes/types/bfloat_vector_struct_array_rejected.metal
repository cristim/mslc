// EXPECT: error a bfloat array in a struct in a buffer is not lowered yet
// Not lowered (known-issues.md).
struct S { bfloat3 v[2]; };
kernel void k(device S* s [[buffer(0)]]) { s[0] = s[1]; }
