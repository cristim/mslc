// EXPECT: error select takes bool, numeric or vector operands
// MSL 6.6: select is not lowered for bfloat (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { a[0] = select(a[1], a[2], o[0] > 0); }
