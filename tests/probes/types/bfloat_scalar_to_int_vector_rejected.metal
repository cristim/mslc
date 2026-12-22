// EXPECT: error a bfloat converts implicitly only to float
// MSL 2.24: a bfloat is not replicated into an integer vector.
kernel void k(device int3* o [[buffer(0)]], device bfloat* a [[buffer(1)]]) { int3 i = a[0]; o[0] = i; }
