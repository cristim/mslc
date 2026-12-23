// EXPECT: error a bfloat pointer local
// Not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { device bfloat* p = a; o[0] = p[0]; }
