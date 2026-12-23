// EXPECT: error an operator does not take a bfloat beside a half
// MSL 3.1: the operators do not mix bfloat and half.
kernel void k(device float* o [[buffer(0)]], device bfloat* a [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = a[0] + h[0]; }
