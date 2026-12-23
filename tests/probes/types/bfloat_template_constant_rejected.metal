// EXPECT: error a non-type template parameter of that type is not lowered
// Not lowered (known-issues.md).
template <bfloat N> float g() { return N; }
kernel void k(device float* o [[buffer(0)]], device bfloat* b [[buffer(1)]], device half* h [[buffer(2)]]) { o[0] = g<1>(); }
