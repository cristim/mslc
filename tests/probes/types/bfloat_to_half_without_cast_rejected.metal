// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: bfloat does not convert to half implicitly.
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { h[0] = a[0]; }
