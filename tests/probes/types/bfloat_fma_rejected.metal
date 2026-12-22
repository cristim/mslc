// EXPECT: error fma of a bfloat is not lowered
// MSL 6: not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { a[1] = fma(a[0], a[0], a[0]); }
