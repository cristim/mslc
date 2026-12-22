// EXPECT: error a bfloat in a constant expression is not lowered yet
// Not lowered (known-issues.md).
constant bfloat c = 1.5bf;
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = c; }
