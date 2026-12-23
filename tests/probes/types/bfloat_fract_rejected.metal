// EXPECT: error fract of a bfloat is not lowered
// MSL 6: not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { a[1] = fract(a[0]); }
