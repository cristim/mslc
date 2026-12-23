// EXPECT: error a bfloat, a matrix or not a struct
// Not lowered (known-issues.md).
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = ((device bfloat*)h)[0]; }
