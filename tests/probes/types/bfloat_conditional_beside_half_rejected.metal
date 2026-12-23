// EXPECT: error an operator does not take a bfloat beside a half
// MSL 3.1: a conditional does not mix bfloat and half.
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = o[1] > 0 ? b[0] : h[0]; }
