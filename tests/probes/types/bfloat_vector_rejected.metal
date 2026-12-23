// EXPECT: error bfloat vectors and matrices are not lowered yet
// MSL 2.2: not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { bfloat2 v = {}; }
