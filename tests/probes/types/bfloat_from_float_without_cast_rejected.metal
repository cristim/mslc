// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: float does not convert to bfloat implicitly.
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { bfloat x = o[0]; a[0] = x; }
