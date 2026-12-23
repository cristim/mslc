// EXPECT: error sqrt takes numeric scalars or vectors
// MSL 6.5: math functions are not lowered for bfloat (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = sqrt(a[0]); }
