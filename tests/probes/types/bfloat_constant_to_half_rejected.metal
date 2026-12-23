// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: a bfloat constant does not convert to half.
constant half c = bfloat(1.0f);
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = c; }
