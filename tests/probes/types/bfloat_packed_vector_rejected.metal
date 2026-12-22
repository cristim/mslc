// EXPECT: error bfloat vectors and matrices are not lowered yet
// MSL 2.2.3: not lowered (known-issues.md).
kernel void k(device packed_bfloat3* p [[buffer(0)]]) { p[1] = p[0]; }
