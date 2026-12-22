// EXPECT: error exp of a bfloat is not lowered
// MSL 6.6 names half and float only, so no math function takes a bfloat (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = exp(a[0]); }
