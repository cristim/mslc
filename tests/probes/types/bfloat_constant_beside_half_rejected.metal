// EXPECT: error an operator does not take a bfloat beside a half
// MSL 3.1: the folder does not mix bfloat and half either.
constant float c = bfloat(1.0f) + 1.0h;
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = c; }
