// EXPECT: error a function constant of bfloat is not lowered
// Not lowered (known-issues.md).
constant bfloat c [[function_constant(0)]];
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = c; }
