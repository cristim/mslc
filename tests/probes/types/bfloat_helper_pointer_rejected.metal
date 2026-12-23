// EXPECT: error a bfloat pointer parameter of a helper function ("p") is not lowered yet
// Not lowered (known-issues.md).
float f(device const bfloat* p) { return p[1]; }
kernel void k(device bfloat* b [[buffer(0)]], device float* o [[buffer(1)]]) { o[0] = f(b); }
