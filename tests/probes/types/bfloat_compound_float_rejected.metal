// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: a float sum does not narrow back into a bfloat.
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { a[0] += 1.0f; }
